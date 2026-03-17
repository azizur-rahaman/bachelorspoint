import { Controller, Post, Body, UseGuards, Request, Get, Param } from '@nestjs/common';
import { MessService } from './mess.service';
import { JwtAuthGuard } from '../auth/jwt-auth.guard';

@Controller('mess')
export class MessController {
  constructor(private messService: MessService) {}

  @UseGuards(JwtAuthGuard)
  @Post('create')
  async create(@Body() body: any, @Request() req: any) {
    return this.messService.create(body.name, body.messId, body.messPassword, req.user.userId);
  }

  @UseGuards(JwtAuthGuard)
  @Post('join')
  async join(@Body() body: any, @Request() req: any) {
    return this.messService.joinMess(body.messId, body.messPassword, req.user.userId);
  }

  @UseGuards(JwtAuthGuard)
  @Get(':messId')
  async getMess(@Param('messId') messId: string) {
    return this.messService.findByMessId(messId);
  }
}
