import { Injectable, ConflictException, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Mess } from './schemas/mess.schema';

@Injectable()
export class MessService {
  constructor(@InjectModel(Mess.name) private messModel: Model<Mess>) {}

  async create(name: string, messId: string, pass: string, creatorId: string): Promise<Mess> {
    const existing = await this.messModel.findOne({ messId }).exec();
    if (existing) {
      throw new ConflictException('Mess ID already exists');
    }

    const newMess = new this.messModel({
      name,
      messId,
      messPassword: pass,
      managers: [new Types.ObjectId(creatorId)],
      members: [new Types.ObjectId(creatorId)],
    });
    return newMess.save();
  }

  async findByMessId(messId: string): Promise<Mess | null> {
    return this.messModel.findOne({ messId }).exec();
  }

  async joinMess(messId: string, pass: string, userId: string): Promise<Mess> {
    const mess = await this.messModel.findOne({ messId }).exec();
    if (!mess) {
      throw new NotFoundException('Mess not found');
    }
    if (mess.messPassword !== pass) {
      throw new ConflictException('Invalid password');
    }

    const userObjectId = new Types.ObjectId(userId);
    if (!mess.members.includes(userObjectId)) {
      mess.members.push(userObjectId);
      await mess.save();
    }
    return mess;
  }
}
