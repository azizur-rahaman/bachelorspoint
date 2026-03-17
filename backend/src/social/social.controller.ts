import { Controller, Post, Body, UseGuards, Request, Get, Param, UseInterceptors, UploadedFile } from '@nestjs/common';
import { SocialService } from './social.service';
import { JwtAuthGuard } from '../auth/jwt-auth.guard';
import { FileInterceptor } from '@nestjs/platform-express';
import { diskStorage } from 'multer';
import { extname } from 'path';

@Controller('social')
export class SocialController {
  constructor(private socialService: SocialService) {}

  @UseGuards(JwtAuthGuard)
  @Post('post')
  async create(@Body() body: any, @Request() req: any) {
    return this.socialService.create(
      body.description,
      req.user.userId,
      req.user.name,
      body.postImageUrl,
      body.postUserProfileImageUrl,
    );
  }

  @UseGuards(JwtAuthGuard)
  @Post('upload')
  @UseInterceptors(FileInterceptor('file', {
    storage: diskStorage({
      destination: './uploads',
      filename: (req, file, cb) => {
        const randomName = Array(32).fill(null).map(() => (Math.round(Math.random() * 16)).toString(16)).join('');
        cb(null, `${randomName}${extname(file.originalname)}`);
      },
    }),
  }))
  async uploadFile(@UploadedFile() file: Express.Multer.File) {
    return {
      url: `/uploads/${file.filename}`,
    };
  }

  @UseGuards(JwtAuthGuard)
  @Get('feed')
  async findAll() {
    return this.socialService.findAll();
  }

  @UseGuards(JwtAuthGuard)
  @Post('like/:postId')
  async toggleLike(@Param('postId') postId: string, @Request() req: any) {
    return this.socialService.toggleLike(postId, req.user.userId);
  }
}
