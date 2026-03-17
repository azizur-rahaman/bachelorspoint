import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { MessService } from './mess.service';
import { Mess, MessSchema } from './schemas/mess.schema';
import { MessController } from './mess.controller';

@Module({
  imports: [
    MongooseModule.forFeature([{ name: Mess.name, schema: MessSchema }]),
  ],
  providers: [MessService],
  controllers: [MessController],
  exports: [MessService],
})
export class MessModule {}
