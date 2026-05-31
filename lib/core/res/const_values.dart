
import 'package:flutter/material.dart';
import 'package:home_service_app/core/res/assets_values_manager.dart';
import 'package:home_service_app/core/res/utils.dart';
import 'package:home_service_app/model/category_model.dart';
import 'package:home_service_app/model/service_model.dart';

class ConstsManager {
static const List<ServiceModel>  listServiceModel = [
  ServiceModel(
    title: Utils.serviceTitle1,
    providerName: Utils.providerName1,
    rating: 4.5,
    reviews: 130,
    oldPrice: 180,
    newPrice: 150,
    imageUrl: "https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=400",
  ),
  ServiceModel(
    title: Utils.serviceTitle2,
    providerName: Utils.providerName2,
    rating: 4.0,
    reviews: 95,
    oldPrice: 120,
    newPrice: 80,
    imageUrl: 'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400',
  ),
  ServiceModel(
    title: Utils.serviceTitle3,
    providerName: Utils.providerName3,
    rating: 5.0,
    reviews: 240,
    oldPrice: 220,
    newPrice: 200,
    imageUrl: 'https://images.unsplash.com/photo-1527515637462-cff94eecc1ac?w=400',
  ),
  ServiceModel(
    title: Utils.serviceTitle4,
    providerName: Utils.providerName4,
    rating: 4.0,
    reviews: 88,
    oldPrice: 100,
    newPrice: 50,
    imageUrl: 'https://images.unsplash.com/photo-1621905251918-48416bd8575a?w=400',
  ),
];



static List<CategoryModel>  categories = [
  CategoryModel(name: Utils.carpenter, icon: Icons.handyman, serviceCount: 20),
  CategoryModel(name:  Utils.cleaner, icon: Icons.cleaning_services, serviceCount: 14),
  CategoryModel(name: Utils.painter, icon: Icons.format_paint, serviceCount: 8),
  CategoryModel(name: Utils.electrician, icon: Icons.electrical_services, serviceCount: 15),
  CategoryModel(name: Utils.beauty, icon: Icons.face_retouching_natural, serviceCount: 12),
  CategoryModel(name: Utils.acRepair, icon: Icons.ac_unit, serviceCount: 10),
  CategoryModel(name: Utils.plumber, icon: Icons.plumbing, serviceCount: 25),
  CategoryModel(name: Utils.mensSalon, icon: Icons.content_cut, serviceCount: 5),
];
}