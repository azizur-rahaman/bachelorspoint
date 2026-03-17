import { Injectable, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Post } from './schemas/post.schema';

@Injectable()
export class SocialService {
  constructor(@InjectModel(Post.name) private postModel: Model<Post>) {}

  async create(description: string, userId: string, name: string, postImageUrl?: string, postUserProfileImageUrl?: string): Promise<Post> {
    const newPost = new this.postModel({
      description,
      user: new Types.ObjectId(userId),
      name,
      postImageUrl,
      postUserProfileImageUrl,
    });
    return newPost.save();
  }

  async findAll(): Promise<Post[]> {
    return this.postModel.find().sort({ createdAt: -1 }).exec();
  }

  async toggleLike(postId: string, userId: string): Promise<Post> {
    const post = await this.postModel.findById(postId).exec();
    if (!post) {
      throw new NotFoundException('Post not found');
    }

    const userObjectId = new Types.ObjectId(userId);
    const index = post.likes.indexOf(userObjectId);
    if (index === -1) {
      post.likes.push(userObjectId);
    } else {
      post.likes.splice(index, 1);
    }
    return post.save();
  }
}
