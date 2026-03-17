import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { Document, Types } from 'mongoose';

@Schema({ timestamps: true })
export class Mess extends Document {
  @Prop({ required: true })
  name: string;

  @Prop({ required: true, unique: true })
  messId: string;

  @Prop({ required: true })
  messPassword: string;

  @Prop({ default: 0 })
  totalDeposit: number;

  @Prop({ default: 0 })
  totalMeal: number;

  @Prop({ default: 0 })
  totalBazar: number;

  @Prop({ type: [{ type: Types.ObjectId, ref: 'User' }] })
  managers: Types.ObjectId[];

  @Prop({ type: [{ type: Types.ObjectId, ref: 'User' }] })
  members: Types.ObjectId[];
}

export const MessSchema = SchemaFactory.createForClass(Mess);
