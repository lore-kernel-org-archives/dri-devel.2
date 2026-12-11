Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6EA606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qt/Tf8Nv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58F65113571;
	Fri, 11 Dec 2026 19:55:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B531D11355D;
 Fri, 11 Dec 2026 19:54:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797018892; x=1828554892;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=W363I+qzDXCIXm7DlRiKzz8V83Q2vqPDGKwe06fgn3s=;
 b=Qt/Tf8NvIPoGKn6A5+y4clJMfb5ozkvr38CE7dZcXznuSH6/3MsvDtz+
 1iEmfq8ehb4TxY11nAdCYy+Wh0H6VX0onIJgsQbQIu6CGYukJVKjbkBZl
 K9hwdkpFuODzc1U+s55R/X/1fijFdYZe0qViOtM11yU4EtPm/pJKmB2cK
 JMZfiyumG4pZ/UY9gvblhW9DtH5MC2hyEbQSBHJaoLptoi7l5b/ZRUjSW
 ZOOFlxKJz2rDE44q88Xha00ZXaPH2xav9qSfm4NCITfo9YpGsjoBnrtEP
 S7e3Ybu4nIu3/p3SfwoSfIht1NidCY9tq2ypyjlcBkvu/uYQOLmw/QHri g==;
X-CSE-ConnectionGUID: Q5wHFGu5Ss+Y+sq492qH1A==
X-CSE-MsgGUID: xzz++GBuRb6Me4Zq5kdd5A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958373"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5958373"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:51 -0800
X-CSE-ConnectionGUID: 28M35o0hQfqiLRRQ4Tq2zQ==
X-CSE-MsgGUID: 97glNAQMRim3z/aJtlUznw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="17597965"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 11:54:51 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:50 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:54:50 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:54:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AhrgTX9KArq3z7p0CxB8zUEThiFNRVKFkDjLdfMyNTshftrbVXA7vi4/S5TYBWuIezUk0+XxvM6Bs+VUAWPAJ/kTXQFYLO1RDueYXfVayb5BL+4GzKqHhj+7iHK5k4zui31mMQ/eEXFBpsnQZbvh7RlAj4erVaqk+Ph6kU6rbn2uVlMLwrnKVCM3li49PF3sN8okPToZAK+ej4uuNdvgFLtqSBlzwlMZ138BFmtzLV+tulVlGJQr8OdApNVRU3Tjy5nWEZDE4GCP3AvdgCpAQJbHjwM09Rhf6tiMBHmG+pVAoFfecj71Z7ROajejUr/PKp7yQNlnIc+LQgBXo0XmlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W363I+qzDXCIXm7DlRiKzz8V83Q2vqPDGKwe06fgn3s=;
 b=l8QTwG0JcxTXbdI0puSX3pyj0Zbr0gKtk9wUhV8BM2fAWJFhqH48EoozN5cz3oJxKGvnfQUtpUE0xa3j/sIDsThDAuDbwHD2HKlpAAZnlrbapB5P5X4ykzl6dwDYXnSCVjxLqfkC9DWooPwZr/WfzhAtG0yBvr7Jsxg5oZKvf4LQKrEK/rIcvb5k3U+24zKFgPRZvCfyResmtKDxrznkOM/+UIDIaRwVFmIWo8G8RgdLkuI4lI4HbA6V2VrK8Pjt1ZPlWhV2JPNXihT0Ya7loPpTPspkK2jGdZMdv1JCMfskFNXhsbrCABoUUU3d5TSfAmSj4G5DXW31KqkF6Ia97Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV2PR11MB864032.namprd11.prod.outlook.com (2603:10b6:408:3a9::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 19:54:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:54:42 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>, <netdev@vger.kernel.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, "Donald
 Hunter" <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>, "Riana
 Tauro" <riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 2/3] drm/ras: Show retired page addresses in hex
Date: Fri, 11 Dec 2026 14:54:34 -0500
Message-ID: <20261211195431.3860301-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
References: <20261211195431.3860301-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0020.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::30) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV2PR11MB864032:EE_
X-MS-Office365-Filtering-Correlation-Id: 4bf66b3e-0fbb-4556-b118-08df57c098df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|261021123027099003|261026121527099003|261028144727099003|261022075727099003|18002099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: sQyyNIYgUkFdzacsESY2Q7yr7ZdG7EuM67ePGfIZuz3Sndqx88uQRsbIIxNrvxwBOLSzJ4e4Hh1kFEXnV/Xbr8MbwRo7vw4UKxkvlGC0dOLeG1titNUg6gIHtGCLT5E4YBLj0i59+0t23/obhSeL9U78Oa/BnUirek7JztYEzaYACdiA3mbhIWn9tZpGd4pVMcB1//m9FVxgWT9bYopD9ofrYedIrnWTFeTy9myQlJ+5MlsjkusinvKPTsuZx+m5Ko3+8Ks35DzDNhsADaUzloNGA7bSyHV2RlJl9jCLikCEhA1sQPZOEuUcvJCF1Y0JZDsFaTu9DBDf/pyLdnaBc2L2SlkLLzdxTn03GoSLy8irgoxxaE3l/BifimDB5ei/SMz56nbRPOMGq+xKy2m3oIttW9zPCdtwy9a2ysuBXgdJx5kEezinLTHHdceh6WScDf55bUIPcmowjjpgg5duQxzK2W00cipjfBMPtBT76a6qPaAx9xRqhNRueQh9TU63yxozFpD3m0W6y/21tFrq1hHVSpYSyaqL8mEjB0xSp93fW0Vqu9eJtPLl+qFf2DMOQ4L/3V7cj0I4IJxakBU63CCBgMFASz4Wi2iZHXqzwkOtJ/7NnApUDSn6n36RXz1f1M8Blp0ld2XHJRGPizzRknN0AO9T8uSzeCSb4YiHgY8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261022075727099003)(18002099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?5hUoB+Bk0IIC5oNIdDWwPogVQbsB5eXDg+5yUrWkuHRyaEasGqNN3372v42L?=
 =?us-ascii?Q?onZszagvLkUeyYCxpjKTzDEoMWxCYT+e3w0eGI+s2o7ObARtug1rYeY23Y85?=
 =?us-ascii?Q?+LSq9i2zp5pUgNM0w8Rr+2nJ46oBshxlAHIARM8HODQIPgu0Ezk1Gq7wNiLT?=
 =?us-ascii?Q?zu5GIbAa0f4k+C+WDbKIeC9Osu3K2bV3vnB0RrDoaWGGRsJs59him+SAds9G?=
 =?us-ascii?Q?4asojcCq5dc7Bq7xOiD2wMf8bgvntHf/530rvuLESOuDjzba8aWE+kVN7o6y?=
 =?us-ascii?Q?JzFcV3XE6TaH739McCyUFtB7mO3Rg7xUEiOLbk7/ixus6RlkfnIMW1xnZzBU?=
 =?us-ascii?Q?2ULvdKOlZBsgILvxRSngWDqyYQIEDnX4thTLZ69I2RuKvcdEAXfp+sdXzT3l?=
 =?us-ascii?Q?6XAeXlFuyxZtNqbtId3nUg0KaQz7ecA6rVKtkkObO6zOQbmiU/tsdyQ1wKdn?=
 =?us-ascii?Q?Ceeg1/o1eWCiftYNgxgvsK1a9UFb7MwpS4udG/EJTLCG67l/pvBdcbuMRIfZ?=
 =?us-ascii?Q?jTLQAr+rUvDQ/voj01WSr113OKAKPnTpOZK5sNTq5RNCF67IwO4zMxdjWrhG?=
 =?us-ascii?Q?i5ecjAFiYGQlxk+EOFfn9kM7CG3j2OzigO3LT0XcznRPa2vJKeHm+I+p4Ohc?=
 =?us-ascii?Q?hYchPkQA0MGKfmT2t0JKb27ep+5Hk2CE7UC3GZ54lv0JvqpJZP0mVdlZ7iKp?=
 =?us-ascii?Q?P/jpOA7KxSoK07iz1nansZJjUOLThYfo37XudegN0dmkU+aCmWj0Ji8ETdAt?=
 =?us-ascii?Q?UZJksMI3dAoPqG1odNizUmqpx65mqKfqmPNZjhhYyONHEIV/WS3wZRvW90w4?=
 =?us-ascii?Q?jfAol54q96gH5JEIyZNioVXNFdpvfLV50EKSju0fx3wkKTCQVE6PyTJAqvIr?=
 =?us-ascii?Q?nXtfVpBNE9Yd7jJLbsMpSKc8Y/oERTDxLlAQbyNjBdTvUqyoVj2Bhz/6KAN/?=
 =?us-ascii?Q?yeLiF+6OjEHI11hzAenYuyYta8JtDbbxM/2gYJUwsWLyG2jeLnmBCv4FFuC/?=
 =?us-ascii?Q?+1UH0/Gob3v4ZRm4DyzyKGRvD99HulrwbVdJFk/ayFSz+PejhLpC9Dcv7WYG?=
 =?us-ascii?Q?jLkLMrjfrFH0Zsq1lHDcJhPdA77SZw+c33Zz+fhZZSrRDCSwbTIbBQdkubl8?=
 =?us-ascii?Q?1TMu0t0fw/6kIHi3LSakoAH0wRVIJtBaBxPMsv8497bwhTjR0uV8iUCHkC5N?=
 =?us-ascii?Q?W+RMN2aMeFUPbNAbPBkaistr/x75TZWyhMQ5klkf4xGjlxvtSMQa3kxS2ISA?=
 =?us-ascii?Q?1rhNXqK8uOGnyQvLrYqR1k0j/Yg/aTS2ZAWAiBepB0XkrRxLvCJLlFiEXxuv?=
 =?us-ascii?Q?aOojWInu+wHfGHCOXoGaWrstApbc9iz+dqIEYYHPMkvTHQKNxUb++IKyI5E9?=
 =?us-ascii?Q?wGrJj6JY2aqIwIBoxh4etQu6a8eysFj0TEjs8+6Ae7ejkgxKjiozR0pBjNT2?=
 =?us-ascii?Q?EthuPqxxCJMQij7PnpZkTRK6DMmzu1p6zJBEiA72pZynbK/fqnSR698gGLqX?=
 =?us-ascii?Q?FRIBOae4CPEwWzfZBf5RmG3xe9NOkTtRJ+AJ/HCs0nalLJd621hl5iFHR5Xm?=
 =?us-ascii?Q?QWtgqCTA6QLl3DxmfoULY46cEtin6phKDAdaXoNaDGl2tXUrZAfx5PRk4MDx?=
 =?us-ascii?Q?3G33k5JwKtvzbDIOgJJP4JDRZkCHjA+C+EmYZ28q9ac5S2ZUaZGccaLtPyj6?=
 =?us-ascii?Q?BrMH4PuW0+sI81yfIgSSnDqtEUO3qfdC2n6Qu6Raf4+wAlmHDP+uHHU9CAcE?=
 =?us-ascii?Q?NmfyWtsGmA=3D=3D?=
X-Exchange-RoutingPolicyChecked: eFEspsrvW34yopXIUYDzxAKy/rIu1k09k+UvrcrkVcSJ+e6N1ygfRGkLSObvYScnJOZxAKLwFqsaee1UygRLbS3Es+7TXviZvVwRVsSqNnBL3ANaX3UPoOJLk9gsnP1GNsWJt4GFqboBTe4w9MByK071a84Mdut1EkYLbnGn/wnbvKi7Eb2U54lGx1SLKKcO8PFodt0TjB+Q+ssWMJxhG907p5/FfanHfdLieGIZ+xtU7XBuPBElOx9xdUJ4HXbvp5hW4UO+74fe1vKr5YttPqdQHDwg8HHOjv86LV9Hqyf/mzz456Nd20okb1z24wX8blOTaY/Z/g8BjOWAb627OQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bf66b3e-0fbb-4556-b118-08df57c098df
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:54:42.2564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ikTU330j1pKxzfZMprRd8LAc/pnVjczH2tjxTsAAj1DRo5IWmk1m4PrleQMyNxyhQwTsCjmZNYOWATRxGDnkNw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB864032
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add display-hint: hex to the retired page address, so tools like ynl
show it in hex, as addresses usually are. The hint only affects how
the value is shown, so the uAPI and the generated code do not change.

Suggested-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/gpu/drm-ras.rst            | 4 ++--
 Documentation/netlink/specs/drm_ras.yaml | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
index edc2436c2ddc..e57b4048b5e4 100644
--- a/Documentation/gpu/drm-ras.rst
+++ b/Documentation/gpu/drm-ras.rst
@@ -162,8 +162,8 @@ Example: List the retired pages of a given node
 .. code-block:: bash
 
     sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id":2}'
-    [{'address': 12806983680, 'size': 4096, 'status': 'retired'},
-     {'address': 12806987776, 'size': 4096, 'status': 'retired'}]
+    [{'address': '0x2fb5b1000', 'size': 4096, 'status': 'retired'},
+     {'address': '0x2fb5b2000', 'size': 4096, 'status': 'retired'}]
 
 Example: Query the maximum number of retired pages of a given node
 
diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
index 7cab42685568..d74fa7d229b3 100644
--- a/Documentation/netlink/specs/drm_ras.yaml
+++ b/Documentation/netlink/specs/drm_ras.yaml
@@ -168,6 +168,7 @@ attribute-sets:
         name: address
         type: uint
         doc: Device address of the retired page.
+        display-hint: hex
       -
         name: size
         type: uint
-- 
2.56.0

