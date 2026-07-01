// @flow
import Sequelize from 'sequelize';
import postModel from './post';
import config from '../../config/db';

const env = process.env.NODE_ENV || 'development';

const dbConfig = config[env];
// eslint-disable-next-line max-len
export const sequelize = new Sequelize(dbConfig.database, dbConfig.username, dbConfig.password, dbConfig);

export const db = {
  Post: postModel(sequelize, Sequelize.DataTypes),
};
