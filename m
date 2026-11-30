Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E72C606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 21:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FhjH/RT2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7348410E043;
	Mon, 30 Nov 2026 21:52:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7164910E043
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 21:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796075567; x=1827611567;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=81joJibf6RxFt/piglpgJbxTXNOXde/WNGJbiGDKRZQ=;
 b=FhjH/RT2zvdCW8aN2HHOWE58BuHAreOCnS87yu3E5o3UNnLNZQA7FRdG
 kLZDU1ufxIRiQCCN5NhO9iLKBCit4ldLVDrvVL4uR9D7RnpsYEigM0Ga+
 buB6So+LblrEnOzHkuW6O1qlZRjwReUefJXkdWG+rnZj1vGxCKNxDtHru
 Hpwb8Jf3p23qd2hnQ/HrlrU8jGGNtaGVw83jb1+8GDGld5tm30AG21EJd
 2xkx1xJmKvgYFcgF9cVVHRBFaDPmqe1Q5M8D9YRv5i+616IEjJDVxd73E
 caSppcrwdXQBXtQwyObZ6XHee7xUWWjCxki0ukRYYsnS6C2wqIQg/mVwd w==;
X-CSE-ConnectionGUID: hopb03cfRFaHEyxcK6K/iQ==
X-CSE-MsgGUID: 87LbN3A9Sc6cys5dV0OeZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4841343"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4841343"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:52:47 -0800
X-CSE-ConnectionGUID: 6/SQ9irnQYSc2D/3sLeoKQ==
X-CSE-MsgGUID: oLMYhM/zQkuUC7k83Fgh9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="12881634"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 13:52:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:52:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 13:52:46 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 13:52:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eScitmoECO/HGIsG/w8JwHdXKWRtOFLVoa5+OyrN6+cz2cTq3VqDSiaz4ivJKkZaATsmD/0yAPw0zPq65QLh2jMeChlTSjJxcvyoXG1N0OY9KwawImHci9epPqp+rmWbb1rvEIvNwCMwO71yMvnZaef9Oe8rm8FBQnEIgAswWiF6hsXyvuWKmvSbNycKBDJLDLTnXERWgDfB+rvlpf5ASC6x56soHwxoUa7l728j01cRsfmjBbQV+UAXvjEfWHWLJrMMoDwyBPJnrUokpwMOxLfqEl+nEZjsuYBTXRyoBQ13KUDfFQzEpVO4Q9Y+AodkS22WQFWC+oaD+194Bfg7bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=81joJibf6RxFt/piglpgJbxTXNOXde/WNGJbiGDKRZQ=;
 b=s2q0pgwNhZPa+fEBmJafzqLrhgB1Hhl6De4RkI4o2dpNzUZ4oJu5osExX1AwOCYMmmEuTmriMKbInXXZsV4vvkvKh0Y3QkaD+3zVam0qMNRUtU0UDzUQoei8sC+wEVlDwvw+DyQPffQa52iUYHSO8MadxQTJkZKri58w9b8xq1KoNOi5mbrMrxA/E8DHVEZkmPbdanlhnjE4SWEJtkxPcnsJA8eOZctBlTfQcrqHiQtV6lPV0wc32nYlsMADl9RAK1MLpH31ow1s2gHI1fu+1rdNm2kIz4SopKRh1Yo2rcRPg3afsAyK9j/2dmhBW5+IdZId9Qjce7Olv46vJ1n79g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV8PR11MB8533.namprd11.prod.outlook.com (2603:10b6:408:1e5::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 21:52:33 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 21:52:33 +0000
From: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
To: "dakr@kernel.org" <dakr@kernel.org>
CC: "christian.koenig@amd.com" <christian.koenig@amd.com>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>,
 "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "joonas.lahtinen@linux.intel.com" <joonas.lahtinen@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>, "Brost, Matthew"
 <matthew.brost@intel.com>, "dri-devel@lists.freedesktop.org"
 <dri-devel@lists.freedesktop.org>, "maarten.lankhorst@linux.intel.com"
 <maarten.lankhorst@linux.intel.com>, "linux-next@vger.kernel.org"
 <linux-next@vger.kernel.org>, "alexdeucher@gmail.com"
 <alexdeucher@gmail.com>, "alexander.deucher@amd.com"
 <alexander.deucher@amd.com>, "jani.nikula@linux.intel.com"
 <jani.nikula@linux.intel.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "tursulin@ursulin.net" <tursulin@ursulin.net>, "airlied@gmail.com"
 <airlied@gmail.com>, "aliceryhl@google.com" <aliceryhl@google.com>,
 "broonie@kernel.org" <broonie@kernel.org>
Subject: Re: [RFC] linux-next: replace the DRM trees with a single
 drm-for-linux-next
Thread-Topic: [RFC] linux-next: replace the DRM trees with a single
 drm-for-linux-next
Thread-Index: AQHdavnXkJHPSGLBYUixFm3E0UQmvLcbIFCAgAAIRYCAAAtfgIAAZcKAgAEkjQCAABEGAIAACJYAgAAEHYCAABjoAIAAA7UAgAA8TYCAAA5wAIAAgEEAgABuzoCAAFEnAIABhn4AgAAabACAD6bpgIAXiN+A
Date: Mon, 30 Nov 2026 21:52:33 +0000
Message-ID: <234dad9e5558548a724b0c572b4857361760af7c.camel@intel.com>
References: <aupFKGpAwAiGXN0U@intel.com>
 <DMLVPRO7XF7F.21199FO61MFRD@kernel.org>
 <CADnq5_N-6_T8EnihjoTSqpHGb_mZPogi6z=Ti-7_oue5d07oTw@mail.gmail.com>
 <aupktBCwcN_coHEH@intel.com> <DMLY7GDT8VBO.EE1P01ZX2HPK@kernel.org>
 <auqaZdocMvOIxN1c@intel.com>
 <CAPM=9tzu6MYQ-Y0iYK=2PLiM5=1BsEN+Q5WnmYh=hkKnLJ4b1Q@mail.gmail.com>
 <DMMDNQ0GD6AP.6HPRG6JWUEYQ@kernel.org> <autvCxZuSCxFjtgr@intel.com>
 <DMMS9R5JJ4ME.TBIB1TNLB3IP@kernel.org> <auz6sKjP98m3IoG3@intel.com>
 <DMNO09PAED4M.34GSWNA0Q55E1@kernel.org>
 <DMW50R7OLMBC.2937FMZK59SIH@kernel.org>
In-Reply-To: <DMW50R7OLMBC.2937FMZK59SIH@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR11MB5990:EE_|LV8PR11MB8533:EE_
x-ms-office365-filtering-correlation-id: 90549930-e220-4cc6-0223-08df4f2c3d50
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|7416014|376014|23010399003|38070700021|10067099003|56012099006|11063799006|261022105027099003|261022075727099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|6133799003|3023799007;
x-microsoft-antispam-message-info: /hgpqa3LV9Sz0rsy5DHxo2TwqaG+lLvbDCXxh+7LI3pdk7sAvPxBOKIrhuMbuMTHpOxJXj3ZN3MZp5up2Qcf/DPuF0e4/xbkc4IBLHrjwRdBrS2AmNXSwEehVsmiSkVc5Q0tY8N4a3hXqizgFHaMkJ8Q087yG++0fnvDvZf+wmKevYptjAjhQhXGE1Dp2mmRag8sSq6GX5Azp43o4OtGqKFcvEvvHjhcwQfEfLSRAJNFYfB1xGrvtvwozHwts7gSFw1XJzDIww8JmHpL0J2wjXFgYbQgspUln85F4xnkiiz771m8cicJEc7cKf8+GhD4aHOTgtcwRIL/b/J3DaUyqWvzCkp0YfU8dEc0Go5A6szDlz+Y4Jw+Do7g5MpEUumSGTTDU6PvRvyU3ERNz+2cZYCHWjVrHU65vq9AdIYHapDXKxxFip9rdiSuLQjy2vs1x9uDU4aO3DeM6xLtYvrcfVTqkTI2Cgu1Mz1TxyABM78sZtFKlqMAQYe8Tqx6h8rkkU5SOhMzns5N3LAEqzWNK55UPEBzVqpPQxyJ/Zz2M0VGW2AwkFREIjNSz4RdrBCg++nm5g6sZi+U5ETICVnRZWwSYirxFTGhFOl+c+O/ucZ3Fd/xC8zgDzeqwIM/3Qfvp99Jw8ruHwN8oUx33EMXW5fwA/W1MzWedhLv5YwVtEM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(7416014)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022075727099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?blg5QUNzQXFkckVBbTkwWmFSWFpjRmFYR3VqQUM1akZicCtEbmFqT21peUdU?=
 =?utf-8?B?R2VmK3grWi9raExoQUR2S1Uzc3Z2eWhhTVB4WEUxb25IK2oyOFdCU2F1VTIv?=
 =?utf-8?B?Vy9DL1czSm95Z2cxRmJzekVEd3F2aUJuSHdTS0VNM3JlL1FpcTh4YmZJb0lu?=
 =?utf-8?B?Mm02YTcrR0lZZHZzbzdPQkVkUVg1a2FMZDVrTHlsN2d4L21VbVFseUZhcHBI?=
 =?utf-8?B?QjU0OUU5Qjg3cWNuZWxDUkFCT29XNnAwNnk0ZDhiOURjR3E2ZTFoUktQUXFR?=
 =?utf-8?B?c1F2WnhHMmVjUjErbVZGdTNabU9xaHc3NFJ5NVhUZ0JPRE95WFROYXAydnJ1?=
 =?utf-8?B?WTdrZzVIS2V6WHkzZHRPeTNOeStVekloaEl0OUF6WUtnZjRwdUsrWTllS1l2?=
 =?utf-8?B?VWNGaWg2eElrZTRHSVFyTTdkekRWNU1hTFpuUnVRM0krWkx3WkY0NHFFc043?=
 =?utf-8?B?OFJ5T3B2TmttWkNNVXNSZlc5UXYzRVZsNFhERkxuakFIMi8xbGU3TGVmUGho?=
 =?utf-8?B?cFdFTDAzbWJYRFVQZE9jYlVES2xtdERIRFUrMkE2VGdyMW14eXFkWHN0ZHo0?=
 =?utf-8?B?aW5XT1Zta1NXcnJ6QXJ3ejZOT3BMOWhRZWs3ZEFKbGZJUUdmbGNybG9aelRp?=
 =?utf-8?B?dHhOeXcyYzkxYlo5cDU3blZ4aE90WVVlZEJnRjF6dUp1Q3V2d096UVRsRGY0?=
 =?utf-8?B?Wm8yQTludXVicjlXZDVDZm1SdlR5aU0rR0FwQXgxSDdXYWxLeFVIcVQ5U1U3?=
 =?utf-8?B?eTRpZkI5VFQ1Y0xNd2NWdWhOTXNnRG9QaTFzQUJRK21ZN2VhRFAxQVpUK2hp?=
 =?utf-8?B?cFpjVEtOSjFPQUYwNDk1emFCcUlrMFBKei8vekpRM1VZc0hqajk4cVNIZFR6?=
 =?utf-8?B?b3RhcjVkVWZiWHNCUmNBeTBRYlhySjdHZmQxbkRPWXpLNVZXTzFBVDAzUjdJ?=
 =?utf-8?B?cTdqelBjUU05M1pIaVBWbzlKT1VNbGxBOWlKYXBncmUvK0lWbW5sL2JpM05w?=
 =?utf-8?B?L2tiWVZNVThFRmY3U2JkUnJmaFRqS3JlclRYdFNTckRjMUVORGoyYVM3c3Jx?=
 =?utf-8?B?Y2JmNFdHT0hvRDQzT2RzNG90dnJqYlFpWTJ3U2tZcGJqNS9RekkxRHh5cU9R?=
 =?utf-8?B?TTk1OHNkQnNLV1MwZmN5L0VYb0N5ZHJxWDlxZEgvMHJWMFA0K2VjdzJjWG9h?=
 =?utf-8?B?VUlaZXJMcHBscHRpMjVwNzl6bHpCbmNJK21MR2NFS0k3QlJaYnBZblBWNlcv?=
 =?utf-8?B?RjcwVDlkWEk3Uy9HV3YxWmcrZ2ZWTFM5bUMvR0Y5SEU4RE8xMHZVVXB2dXRP?=
 =?utf-8?B?aHZhY2E3THl3QWl3cFBZbGRMYnFZRE5ncHRtU2xLUFB3Y2Q1YmtKUThDTUhN?=
 =?utf-8?B?dWt4NWxldVE4SUpMTlNTUko1RERuRTdQdWtqTFh1K3R3WUNSM1MrUEowdDZH?=
 =?utf-8?B?dWhMbFJmeVdmd1ZjU3o5R2xjK3NyUXl1VDRQRkJKcHM3QWIxbjBMZGJ3MnFl?=
 =?utf-8?B?UWU4eDZDbGFCaW5ONU1aQXBFcFRtVUZOVEViU0haWGMrS3hXZSsxL3RyM3Nr?=
 =?utf-8?B?dzRPZHZTNTIwL0MrSVJldEUyd016QkFOQkorVTkwUzJiUXh4QmdnSWkvb3pl?=
 =?utf-8?B?cFhVWnV1RmZ5cnBwOExnZGdWQndEVHBzV1YyYkQ3SFB3U2R4ejlTZDc4c2Va?=
 =?utf-8?B?WDhic2xTUWpXQ1R0MjZEaFljWGc3UCs3Ujl5c3lYNklzM2k1am1YOG5mYTFq?=
 =?utf-8?B?di9SRnpZTitjQzRVYjNaSldHaWhpZlBZS3YxQWxpODBxaWtkSEJUOFZRVFpF?=
 =?utf-8?B?bnlSc3FuRmFudjdjVXhUTldoM2o0OFYvT2I1bE1xUmFSdkpVOEhTbGp2Kzhj?=
 =?utf-8?B?dVRubzVReldSN3ZCRUppdTJzZGVKUTF6eXVlQzFFMG5GbUQ4RFNwMVR1Y1p6?=
 =?utf-8?B?bnllSFhJL2RQdkx5cVhJbHQ0Znp1QWhLN1NwV3VSakdQbk00NmRkY3JxaUxx?=
 =?utf-8?B?S0RlL09OUllVazJhUDhmR1BNSjNOMlNIeERpRCt2Vm1CMEx4R09CWlA1dzRX?=
 =?utf-8?B?Y2NEK2RmUzJUMjE1Qmt2QmRQRVlEdWMyTGZiem5DQ2pXUzFPMjhlYVc2YWlK?=
 =?utf-8?B?Z2RhWmk4WnVrSHNsclJsSnFtTWp3REFDZW4xT2VPWmpkK0g5aldOdnVCQlp6?=
 =?utf-8?B?R1JUOHk3S255UXZuMXZvVDFJVklRcTRwekV1WjBBMkF3Wm9oaXh3SkZlVm9Q?=
 =?utf-8?B?RTZpY1lIMzhBbWFIazFtbW5kdjRtelYyS2tOK1RXZGRidWNFTGQ1ckFrQUNZ?=
 =?utf-8?B?c2hHbGhxek5PK1VLaWw1UjdVcTNBUTJmRWVQM2R5S21jQksvdm00dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <21B6C14D3DF7224B8CA224B31895CC46@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Stq9XCQncodsvkt/EehAeel/smwGzSPaygYE5T81Hl/TtqpDT6IG6iyg/a5K2v9b2tMqrZvbkKsCJISZ3HvowuYAaVEKCPpDw59Xs9YXJosYCP5iFA21WHTuiNkvb3LYeusZnM4JpQpizAymrltJ2Z3s0WCDX8brkzexPEgUW7cxh3RoqSOTfe3Z09Xl44sPF027hDjDg6qIRhYdtJFCm7IHgh2VYZNGpw6Zw/pY9ZxTkVQ++EB9TvwN3dSHmv85OfOliaQ2ZfFC2XR9mdtlPGSH7KT7RO7HfzPBAknV3CCAjpyL3MNfuunpr1hbjno7qyv/WkjUfRKzotWoMFPxzQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 90549930-e220-4cc6-0223-08df4f2c3d50
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 21:52:33.5397 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YnISkT6seiXz0GhSsPWFzn8luO5bPETrWNa54RxbpCEcBCdy/VZkh20TrnxdTF/4zRQHb1LN/b0gXPjPszQ+JA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8533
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCAyMDI2LTExLTE1IGF0IDIzOjI4ICswMTAwLCBEYW5pbG8gS3J1bW1yaWNoIHdyb3Rl
Og0KPiBPbiBGcmkgTm92IDYsIDIwMjYgYXQgMTI6MjcgQU0gQ0VULCBEYW5pbG8gS3J1bW1yaWNo
IHdyb3RlOg0KPiA+IFN1cmUsIEknbSBoYXBweSB0byBsb29rIGludG8gdGhpcy4NCj4gDQo+IFRo
aXMgaXMgbm93IGltcGxlbWVudGVkIGluIFsxXTsgaGVyZSdzIGEgYnJpZWYgc3VtbWFyeSBvZiBo
b3cgaXQNCj4gd29ya3MuDQo+IA0KPiBDdXJyZW50bHksIGZvciBlYWNoIHRyZWUgdGhhdCBhbHJl
YWR5IGhhcyBhIGZvci1saW51eC1uZXh0IGJyYW5jaCwNCj4gJHRyZWUvZm9yLWxpbnV4LW5leHQg
cG9pbnRzIHRvICR0cmVlLyR0cmVlLW5leHQgd2hlbiAkdHJlZS8kdHJlZS0NCj4gbmV4dC1maXhl
cyBpcw0KPiBhbiBhbmNlc3RvciBvZiAkdHJlZS8kdHJlZS1maXhlcy4gT3RoZXJ3aXNlIGl0IHBv
aW50cyB0byAkdHJlZS8kdHJlZS0NCj4gbmV4dC1maXhlcy4NCj4gVGhpcyBpcyB0aGUgZXhpc3Rp
bmcgc2VsZWN0aW9uIHJ1bGUgaW4gZGltOyB3aXRoIG15IGNoYW5nZXMsIGRybS1mb3ItDQo+IGxp
bnV4LW5leHQNCj4gZm9sbG93cyB0aGUgc2FtZSBsb2dpYy4NCj4gDQo+IFRoZSBtZXJnZSBvcmRl
ciBkaW0gYXBwbGllcyBmb3IgZHJtLXRpcCBpczoNCj4gDQo+IMKgIDEuIEFsbCAtZml4ZXMgYnJh
bmNoZXMsIHRoZW4gZHJtLW5leHQuDQo+IMKgIDIuIEFsbCBwZXItdHJlZSAtbmV4dC1maXhlcyBi
cmFuY2hlcy4NCj4gwqAgMy4gVGhlIGNvbmZpZ3VyZWQgcGVyLXRyZWUgZm9yLWxpbnV4LW5leHQg
YnJhbmNoZXMuDQo+IMKgIDQuIFJlY29yZCBkcm0tZm9yLWxpbnV4LW5leHQuDQo+IMKgIDUuIE1l
cmdlIHRoZSByZW1haW5pbmcgLW5leHQgYW5kIHRvcGljIGJyYW5jaGVzIHRvIGNvbXBsZXRlIGRy
bS0NCj4gdGlwLg0KPiANCj4gT2YgY291cnNlIHdlIGNvdWxkIGVhc2lseSBhdm9pZCBlaXRoZXIg
dGhlIGV4cGxpY2l0IC1uZXh0IG9yIC1uZXh0LQ0KPiBmaXhlcyBtZXJnZSwNCj4gZGVwZW5kaW5n
IG9uIHdoaWNoIG9mIHRoZSB0d28gZm9yLWxpbnV4LW5leHQgaXMgZXF1YWwgdG8sIGJ1dCBrZWVw
aW5nDQo+IGl0DQo+IGV4cGxpY2l0IGlzIGhhcm1sZXNzIGFuZCBrZWVwcyB0aGluZ3Mgc2ltcGxl
IGZvciBicmFuY2gtc3BlY2lmaWMNCj4gb3ZlcnJpZGVzLg0KPiANCj4gZGltIHB1bGwtcmVxdWVz
dCwgd2hpY2ggd3JhcHMgZ2l0IHJlcXVlc3QtcHVsbCwgbm93IGFza3M6DQo+IA0KPiAJQ2xvc2Ug
dGhpcyB0cmVlIGZvciB0aGUgdXBjb21pbmcgbWVyZ2Ugd2luZG93PyAoeS9OKQ0KDQpJIGxvdmVk
IHRoZSBwcm9tcHQgaWRlYS4gVGhhbmtzIGZvciB0aGlzLg0KDQpCdXQgd2UgbmVlZCBhY2sgZnJv
bSBvdGhlciBtYWludGFpbmVycy4gQWNrIGZyb20gbXkgc2lkZSB0byBiZSBjbGVhci4NCg0KPiAN
Cj4gQW5zd2VyaW5nIHllcyBmYXN0LWZvcndhcmRzIC1uZXh0LWZpeGVzIHRvIHRoZSByZXF1ZXN0
ZWQgdGFnLCB1cGRhdGVzDQo+IGZvci1saW51eC1uZXh0IGFuZCByZWJ1aWxkcyB0aXAuIC0tY2xv
c2UtdHJlZSBhbmQgLS1rZWVwLXRyZWUtb3Blbg0KPiBieXBhc3MgdGhlDQo+IHByb21wdC4gRm9y
IHRyZWVzIHN0aWxsIG9wZW4sIGRpbSBub3JtYWxseSBwcm9tcHRzIGR1cmluZyAtcmM0DQo+IHRo
cm91Z2ggLXJjNywNCj4gaW5jbHVzaXZlLg0KPiANCj4gVG8gZW5hYmxlIHlvdXIgdHJlZSBmb3Ig
aW50ZWdyYXRpb24gdGhyb3VnaCBkcm0tZm9yLWxpbnV4LW5leHQsIGFkZA0KPiAiJHRyZWUNCj4g
Zm9yLWxpbnV4LW5leHQiIHRvIGRybV90aXBfY29uZmlnIGluIG5pZ2h0bHkuY29uZiwgYWZ0ZXIg
YWxsIC1uZXh0LQ0KPiBmaXhlcyBlbnRyaWVzDQo+IGFuZCBiZWZvcmUgLW5leHQvdG9waWMgYnJh
bmNoZXMgKGtlZXBpbmcgdGhlIGV4aXN0aW5nIGVudHJpZXMpLg0KPiANCj4gVHJlZXMgY2FuIG1p
Z3JhdGUgaW5kaXZpZHVhbGx5OyBjb29yZGluYXRpb24gd2l0aCB0aGUgbGludXgtbmV4dA0KPiBt
YWludGFpbmVycyB0bw0KPiByZXBsYWNlIGVhY2ggdHJlZSdzIHNlcGFyYXRlIGluY2x1c2lvbnMg
Y2FuIGJlIGRvbmUgb25jZSB0aGUNCj4gY29ycmVzcG9uZGluZyB0cmVlDQo+IGlzIGNvdmVyZWQg
YnkgZHJtLWZvci1saW51eC1uZXh0IGFuZCBkcm0tZm9yLWxpbnV4LW5leHQgaXMgbWVyZ2VkIGJ5
DQo+IGxpbnV4LW5leHQuDQo+IA0KPiAoTm90ZTogZGltIHRlY2huaWNhbGx5IGRvZXNuJ3QgbmVl
ZCBhbiBleHBsaWNpdCBmb3ItbGludXgtbmV4dCBicmFuY2gNCj4gdG8gYXBwbHkNCj4gdGhpcyBs
b2dpYy4gSG93ZXZlciwgSSBkaWQga2luZGEgbGlrZSB0aGF0IGl0IGdpdmVzIG1haW50YWluZXJz
IGFuDQo+IGV4cGxpY2l0DQo+IGJyYW5jaCB0byBpbmRpY2F0ZSB3aGF0IGV4YWN0bHkgZ29lcyBp
bnRvIGxpbnV4LW5leHQgYmVzaWRlcyB0aGUgLQ0KPiBmaXhlcyBicmFuY2guDQo+IEJlc2lkZXMg
dGhhdCwgdGhlIGNvZGUgYWxyZWFkeSBleGlzdHMgaW4gZGltLikNCj4gDQo+IFsxXQ0KPiBodHRw
czovL2dpdGxhYi5mcmVlZGVza3RvcC5vcmcvZHJtL21haW50YWluZXItdG9vbHMvLS9tZXJnZV9y
ZXF1ZXN0cy8xMTUNCg==
