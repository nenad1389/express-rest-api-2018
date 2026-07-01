// @flow
import Sequelize from 'sequelize';
import postModel from './post';
import config from '../../config/db';

const env = process.env.NODE_ENV || 'development';

export const sequelize =
  new Sequelize(config[env].database, config[env].username, config[env].password, config[env]);

export const db = {
  Post: postModel(sequelize, Sequelize.DataTypes),
};
