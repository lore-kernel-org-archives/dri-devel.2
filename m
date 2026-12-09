Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784A4606A339
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 17:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dd8ebOvG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF8EE10EC3D;
	Wed,  9 Dec 2026 17:48:37 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012033.outbound.protection.outlook.com
 [40.107.200.33])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBFAB10EC5B
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 17:48:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CTKPezf1JZi5w/tMcutKLfyoXCExd9bPULByQ8uIEF4LoYoQMq/qvn34ZLOolL4N11/vc0IxzzehkmgfsD/uWntMUNTurjgjUiMv9MFP/R7oCypo0+AmBBMQuvwCOJ2Y7l/OJ+a5qODBs7R6l4ng+lxvrdRqnlFuXMUv4rivxqTZY1ufaskHujDvCqmHLKMLNj7auPJJ6nOwoHB+SiAsP0NZg4Kk1Z25ox0+K6IqElatbJG3EPYEHsRGjQWFjBzjyCamdOWvnj4G9tGUbkKHfOHz+e6xQpy+DqtRaWvNOGsXl7juQ3ZMre+fIegGpGyQktShtSgrdyq/6ACoUsWY7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GBGngmR2k0CJMliR9W0B4IyiIm9sIAgdVD7RLydOF0E=;
 b=rz9g5ivNQ+kNZnT5xfGHNkOJeAxf2NC3Z2u14LVyLhyO8cbKDKsb7b7/qOi+vm3YqqkxSmR6AW70EOa7iccLAczkz7P2TplMUYo1GWlynIN0nAynXJ4YLA3hGSFEJpSQMTy2ns5aTUlEejng+HMhPqdAxCb8Ekc0PpgeldmUhFNOfT2BNtM0pAbUMkFp7kdyClsBo31oucEfIG3Wz9HNyNcddwanFdhSqwnBHRyJXEpmmwk7JD+Uf+7ntPIiplzGPI9i4bYpEbIzkQfzyX7Ie+0jPpxdK1nbI+hztRjTFBdz68zrreyRFG6XFG2TnrAc6aJXoe126akglbq+iFNcKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GBGngmR2k0CJMliR9W0B4IyiIm9sIAgdVD7RLydOF0E=;
 b=dd8ebOvGyWYxV5EggZe7dC7lWbfKs7O3RZCZI2Y6uqineyKGOD4oBwP2b8PH800h3Q+YyIj1Wcgb/UkdYTLOKLDziMKxHuPMvlz+FeWqt9wpw9SmKjsdTyLZmr45L1RyAoxLtOqbpF7FrGcoPijoimh89TmF1A8I6o0YoEyz4h0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BN8PR12MB3441.namprd12.prod.outlook.com (2603:10b6:408:49::16)
 by SA3PR12MB9132.namprd12.prod.outlook.com (2603:10b6:806:394::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:48:12 +0000
Received: from BN8PR12MB3441.namprd12.prod.outlook.com
 ([fe80::3daa:c1f7:ba70:1121]) by BN8PR12MB3441.namprd12.prod.outlook.com
 ([fe80::3daa:c1f7:ba70:1121%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 17:48:09 +0000
Message-ID: <697cfc5d-06d8-48d6-bcd4-69746e30d2cd@amd.com>
Date: Wed, 9 Dec 2026 23:18:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v3] drm/vmwgfx: Don't expose dumb buffer handles
 before they are set up
To: dri-devel@lists.freedesktop.org, zack.rusin@broadcom.com
Cc: linux-kernel@vger.kernel.org, bcm-kernel-feedback-list@broadcom.com,
 maaz.mombasawala@broadcom.com, mripard@kernel.org,
 maarten.lankhorst@linux.intel.com, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch
References: <e441c7778805b7516cbe4bfba9d968d332a7c458.1796227268.git.jayapalashwin.nair@amd.com>
Content-Language: en-US
From: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
In-Reply-To: <e441c7778805b7516cbe4bfba9d968d332a7c458.1796227268.git.jayapalashwin.nair@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0030.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::14) To BN8PR12MB3441.namprd12.prod.outlook.com
 (2603:10b6:408:49::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN8PR12MB3441:EE_|SA3PR12MB9132:EE_
X-MS-Office365-Filtering-Correlation-Id: e545de55-5c6e-47ed-b93b-08df561c960f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|7416014|18002099003|22082099003|260925022911599003|10067099003|261102123227099003|56012099006|260925021311599003|260925021911599003|261026121527099003|261022075727099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|11063799006|261009223027099003;
X-Microsoft-Antispam-Message-Info: ShZdUc+qNBCuvVzU4lSB1+199zPuM2Gw64M33wJ2g1JvHHJ7Zt1gz/0w/Aq7i43w7tTfa/xdfi5BprEokndnnrq6M4Ysag2MVIP0nNBREPs5GppSQ1aP5Met3PftTtLkLoCPOE5ok3LfNOzI090YyPH0eGxxSEwb0bB0F/GjliMESxZbRvpVeNh4CCMeQV6yhIuDUPPgLtyYh+1pfSjFpvwIpSsyoBCqvsmKM1DcBPlB5wN4rx2/wpnTgM5E3G1+gmI26UTKV68S7NkdV2bQ9zj3JiIu4q2aM3mAekhqmDPWzVP03UR0wV5heN1414mlWw8NSaaHCxfbUKkbtyGbQ8pONTfLF5HGlm/3vS5HDTEt53ii8g9DAeX5D/8W8lQB322awS3MtzRsLDIaVWiAlVT4gNZVVCKg2Hc2TP0YNs1ZwB2R8enBv46MzddPBUM0i4w2mBzJCz56mAB+dLMLULJJuKvN//xsZbN9uEv/aYNEFXmi24UirrtMgGFSjuCDGj1vorikUDzs25gSmGaesfXl29dANXhiGNJFxuj/gUsdL6ThjpTeIIKYhMDz4xX6lzF+9fEgqX4gF9wpT8n//lqvlwPBvkeYx13hPmeVSj6duETBD9aZOwqLD56Z97nq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN8PR12MB3441.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(7416014)(18002099003)(22082099003)(260925022911599003)(10067099003)(261102123227099003)(56012099006)(260925021311599003)(260925021911599003)(261026121527099003)(261022075727099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(11063799006)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aFh5NlcramVaMzczWkREalZ4SkRteG8vbUpjY1BPaVBWbTI1S3dMRTY1RExq?=
 =?utf-8?B?U0tmMEZvWDRtUGIwNCt6amJ6bTZJWDZmVnlQanpISm80OHBoeGd6RXpiQUhT?=
 =?utf-8?B?aU9DR2RvNGVyUkRTbnE0V1pmZjBETU5SS2pBOWxPSUhkOVVaOXVnQlpCMytT?=
 =?utf-8?B?UUtNQmsvK0lIeDRyZ3VWdnJIQmVvSnZCMnROWkloazkrOE1kTUMvNHRaK2ox?=
 =?utf-8?B?Z09GZklpQ0hHcExxdHMxU2l2V2hrNG5xSHpwV2RBVEZwS1V1Mzg2Z01LeUdo?=
 =?utf-8?B?bHRjZHhrL1M4OWdhUDVpNDVzNHBhaGMxTzNwNUJNL214THhFWDZhVkdBaDN6?=
 =?utf-8?B?RW9WamxHSHJmQSsvMXN5a3ovYjJ6b0FkbEZmbDZSWmZxTmFIZFF6TTcyU1lX?=
 =?utf-8?B?ZDZINVZmeWl3Qm0zKzllQW1PYmNSSFV0dDVWSkdMbzRjQ2FCRlRudHo2d1FJ?=
 =?utf-8?B?OGFJVmoraThrY2RnUWo3Z29xVGs3Z1VudkVjQ0VLYkdTMVovL1ZQVFhFRzZr?=
 =?utf-8?B?L1FHZGJXTzh3Mzd3UmE2RGwvTFhYTkhYRnBwSndJbWVUK1JxMy9IRWtnelIy?=
 =?utf-8?B?SmlhcklYOWtnSDY4QWNUNTJpZXRqWDdyTHRWMkh0MVdtbThWaG1nVlhIUnhu?=
 =?utf-8?B?MklEeXZMUUxHL2Q2SW1pVlk4eUdxcHZFS0d5TDZ1SWlvTEV4YTNYSlhQMm5o?=
 =?utf-8?B?SWx1VkV2RnhhTTZ1Tm1TQWhobkd0SDBpMWdvSUljNkt2Um1RZkZvMEgyZndO?=
 =?utf-8?B?ZEhmZm9qUkZnanRpUUt2dVViSXNYa0Y3MVp2SkpjNGVjcEtibTg2OTNWdmRY?=
 =?utf-8?B?YTZXd3RObCtpT08ybERqa3FXSm40YTRLYmFtSUFKcW44WTA1YzVTcm1lMm9E?=
 =?utf-8?B?Uy9aWURpUmNwTUkzekhKT0pDSXhyTFR6U0dRdi9sVU9od0ZZejYrR2hBSGpm?=
 =?utf-8?B?aFFCV2J3TlJQM3dMWE9HdGI0SGRWRGY5M2w3bXZ1cW4wbENjTDBYUmV1RjNr?=
 =?utf-8?B?ZmF6SUJpMHNucjM4MVdLcFVDWjE3QmNvODgyOXV4a1FmbzVodCtldHhmbVRB?=
 =?utf-8?B?bWJxdnhLZlZCaEVVaFhQd2F5N2VOVkJJOW8ra21nektvWjhYTnNlaDRMQWZB?=
 =?utf-8?B?MXZTeExBMmRidnJRZ2UrV0MxdEpVc2I1YjJjODd0RWQ2amhySFA2Y21EZ0RH?=
 =?utf-8?B?RjlNQU5zOHE0T3cxV25RSERBTEFuK2hkYXBMQkZTb2NTTXlRblg5YnRZN1RH?=
 =?utf-8?B?V2ZjeVdQWC84cC80azQ3dXBtTGNzVDMwU1NZcTRVMXNKajdDZVBDYVZ2WUh0?=
 =?utf-8?B?VndQMEpsQ0VGVFM0Wld1eWpyNlZBVUcyd05uRkNXQk5vYmNzcnZBUzVwcm9C?=
 =?utf-8?B?NDkzckZUT3huZEFnc1JlY3V4Mk5XamRyL2hOY3c1K2k1dFNnVUdBMnRYenNR?=
 =?utf-8?B?dFJyVXZnMW1IK0hyWncvbExuY1d1cG1UaHRKUHVmUDVKa0hXcEFraDc5ZTFK?=
 =?utf-8?B?SktXdVA0RUtWNDZmMFp1R3VWMkZDNE83aTl0bk1xcmVmV29KSm1Oc0dnSUto?=
 =?utf-8?B?Nko1b0NXYldGb09JMGJ5M04zcU44bDdJcUgxWVJqZlVXQ01oZzVzZ3BPOXly?=
 =?utf-8?B?dm1iT3dWZUk2eVJXNjJQSm5tTFdQSnAvcGM0ZkFaSFRDbGhLSDRIcFBtTW0z?=
 =?utf-8?B?b0RKSC9vVHR6ZFhVWTZJM2M3NTdsME1OeHB0a2I2T3F5NDA4SXI5R1lidzhU?=
 =?utf-8?B?Ky92a3VTMjgyRkRDQ1pXWmlvQ0dzMTZRMFFvMmVlT0l2V0lURWhYdUtxa2dr?=
 =?utf-8?B?dXh3YUF4S2dHYXpyMGpUbFdCYlNKMCtGMHBwYWovZ2lhZ3NRNUxDM1lMUEZl?=
 =?utf-8?B?WmdsTkVpRGNZd1dCeTdxN3NMZm1tUEM0L25Pc3hrb1pOV3pLbVFJSHBSalNh?=
 =?utf-8?B?ZmdXbHZUT3RCUUhuNDN5ODZJQloycnp6OXBIMVUzaWtIWUlQdGI2TWFnbkth?=
 =?utf-8?B?MGVvbUU1bmVGNWJXWDRqQjZmSzZKczNJazc4VjV6ajZqUUgrUXlHcFFxdXlT?=
 =?utf-8?B?QWwxQlhmcU8vSUNQZktiQ0szSUlVWmsxeDNxYnpNZnIxdmJ1bnJvUFlJd3gz?=
 =?utf-8?B?V1hHUW9pYURyN0IwWk9VUTRyeEIvVHZpdUpHTm1MZXdzbG14Z0F0eCs5cmtz?=
 =?utf-8?B?M1QyTUduZmMwSWhtYWxZYnNLcWdmdVhUTDd3MHBwMjloTE52YlpoNjVXM1cr?=
 =?utf-8?B?ZS9NZzJoL3o1Q0JDaW55eDljMTZLMVhsUERwekV1QWFNZUZoZ1Fra3IrYVRZ?=
 =?utf-8?Q?Yfzi4HBvrlgi14F4h+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e545de55-5c6e-47ed-b93b-08df561c960f
X-MS-Exchange-CrossTenant-AuthSource: BN8PR12MB3441.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:48:08.9915 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ahxy+QudEGwIhRumbCzq0VqiwzfdVTTreDbgjH+spZacQj0iC206xt7ry54pi13Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9132
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02-12-2026 23:12, Jayapal Ashwin Nair wrote:
> vmw_dumb_create() publishes the GEM and TTM handles before setting
> vbo->is_dumb and vbo->dumb_surface, which races with concurrent ioctls
> such as GEM_CLOSE and SURFACE_UNREF.
> 
> Add a res_out parameter to vmw_gb_surface_define_internal() so it
> returns the surface reference without creating any handles, and
> install the GEM handle in vmw_dumb_create() after the fields are set.
> The TTM handle is unused for dumb buffers, so drop it.
> 
> Fixes: f42c09e614f1 ("drm/vmwgfx: Fix dumb buffer leak")
> Signed-off-by: Jayapal Ashwin Nair <jayapalashwin.nair@amd.com>
> ---
> v3:
> - Address the Sashiko review on v2:
>   https://lore.kernel.org/dri-devel/sashiko-outbox-223878@kernel.org/
> - Don't create the TTM surface handle for dumb buffers, and install
>   the GEM handle only after vbo->is_dumb and vbo->dumb_surface are set.
> - Squashed the v2 refcount fix into this, subject changed accordingly.
> 
> v2: https://lore.kernel.org/dri-devel/20261119190705.11305-1-jayapalashwin.nair@amd.com
> v1: https://lore.kernel.org/dri-devel/48e6780670395107cc9853bf63fa7ac1d034cdd7.1793249917.git.jayapalashwin.nair@amd.com
> 
>  drivers/gpu/drm/vmwgfx/vmwgfx_surface.c | 81 ++++++++++++-------------
>  1 file changed, 39 insertions(+), 42 deletions(-)
Sorry for the noise! Seems like sashiko is satisfied with the patch this time, i would appreciate any comments on this patch, thanks!
I did run the IGT test for vmwgfx, no issues turned up.

- Ashwin
