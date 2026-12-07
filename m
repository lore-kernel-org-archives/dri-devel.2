Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE72606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 18:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ioOOxy3H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2DF010E606;
	Mon,  7 Dec 2026 18:27:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CB5910E606
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 18:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796668056; x=1828204056;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HQ2b1FvIZxDBCAuE+QUEremInA6eF8Z7b4jx+bctJcE=;
 b=ioOOxy3Hybes+4tQ8hQsV6Sm9EdV9cOs2zt0rhFYqIMH2oXf0NKYX+rS
 FIpP6D9D8ywyY/bQitw4KnpP/nFDcs7EXlEQkxGt3NCJsMwaw1hvJ7f8Z
 8Q48N+g74rxSX7EmlSems+tQ2zCSmdzc7ve8DeNyF0w4AmHa/2rXWUM+k
 397rOqXhrCf55zTbT4I6m75EjiKnoLZXcgccuhwGafC6w5TQKIQiclbZU
 rZeO4c1eZ1vOLghIlIlGMlRLvJlqFSSBn/VprTBZ6kYNPcHpIDw2cMhF/
 f/BZyQ8cSaNjO+mW68esxCr6hvCKrvWgn6tVf4R5SfPHvgDu5m5PHhQ8v w==;
X-CSE-ConnectionGUID: TpVfjSKkRWWypHWaRQgopg==
X-CSE-MsgGUID: dxV70JcbQWuqi+HOw9HcZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5454358"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5454358"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 10:27:36 -0800
X-CSE-ConnectionGUID: bSQLovu1QqeE4T704zN/3w==
X-CSE-MsgGUID: DCVfDyUuTSuJzuCTWQKm+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14693249"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 10:27:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:27:34 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 10:27:34 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 10:27:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pMZoAB1HBmwYOVskhTu2I2kn+jy1k51LvX87Bq6bFyK7/RHEARun4c8MA3CO4CXg1HWdzgz982RakWWMuU6beWQ6eUXJsib53n+3+HcL0iaKjev7qy77XvFLjJcbKUU1HoieK42JZL7oK7HpFAeBpxs9yT54Qmqy8Uab/mWQuci84gcHwDEbWxHRDF3EOM5nv8HI1+pL1EjLyUu7ORc0EJ9XvjVaTfUN6imSEKeTKdcQsTh0RAavmBqWSj54bhUa8Ntlj/TP8MGrYPWKd2R/lPdiDY69YeAMkunKk6kJWQo7eTe6RzNeONI2oJ9ygEEJPSHuIriv3wpk7JtjgLZbwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQ2b1FvIZxDBCAuE+QUEremInA6eF8Z7b4jx+bctJcE=;
 b=qT71CXhod0YcSGZCgxXf5/534bDupfArPJeoNKsfVcPlirpNg2QouMk4FKG8XPjpSYbX4rRP6eGTt9SifmPANltkA9bHjjKY9unJ3MoNh7B35BVSH+6Uxf5E78jn4FXUazcSUFgQOam1XmzTgeKj8GvsQZP/8dsTdlMRWrZzUkGOg+OQJnVlKLKPwHt57XHxmRwUvJ9IjnOS54TOb0YdyZraSuqaU2jdwdm5tHHZ76A8mR5u71Rwu+GQnmGIgObvc1SaACSH8dwblkPC6l+QZAnbNP5SXvGVRZyUmOPjp2H9Cs0rl+ZNtw1exbDleFLYMXCCb3kVUSAEbvyy9jEj1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com (2603:10b6:a03:44f::9)
 by IA4PR11MB9249.namprd11.prod.outlook.com (2603:10b6:208:55f::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 7 Dec
 2026 18:27:24 +0000
Received: from SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4]) by SJ0PR11MB6717.namprd11.prod.outlook.com
 ([fe80::a65b:3b6e:7831:54c4%5]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 18:27:22 +0000
From: "Kim, Dongwon" <dongwon.kim@intel.com>
To: Thomas Huth <thuth@redhat.com>, David Airlie <airlied@redhat.com>, "Gerd
 Hoffmann" <kraxel@redhat.com>, Dmitry Osipenko
 <dmitry.osipenko@collabora.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>
CC: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>, Gurchetan Singh
 <gurchetansingh@chromium.org>, Chia-I Wu <olvaffe@gmail.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>
Subject: RE: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not
 only hibernation
Thread-Topic: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not
 only hibernation
Thread-Index: AQHdhjyKrl/SVaXXFUeIaV655Z7BObdR49oA
Date: Mon, 7 Dec 2026 18:27:22 +0000
Message-ID: <SJ0PR11MB671733A05DCF2CF9728FC875FA572@SJ0PR11MB6717.namprd11.prod.outlook.com>
References: <20261207111654.524381-1-thuth@redhat.com>
In-Reply-To: <20261207111654.524381-1-thuth@redhat.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB6717:EE_|IA4PR11MB9249:EE_
x-ms-office365-filtering-correlation-id: 45a0e646-377c-4c42-cab6-08df548fbc6c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|7416014|1800799024|261022075727099003|38070700021|10067099003|56012099006|261102123227099003|11063799006|261009223027099003|261021123027099003|261026121527099003|261021121427099003|261026140227099003|261009221227099003|261022105027099003|261028144727099003|22082099003|18002099003;
x-microsoft-antispam-message-info: OudoclM6otU6mGq9n9NKZlgmMX85YU8RiVZJAP2e4L0bfUsn3irye+R8HhfkBaeieoI9Tjmihj6io6wLqj0GQkFxnHL3Xtcg1Ct+Yllc3a552Txvsbod8Cdd26hwQWEbZx4f3w0v3hKgpL8W5eSU5GgkLcPM/Zb0X5NgbsLCsgXv2URILyu4jVRwbmq3t/+NUZGJAOD+Vbc8gQt45ToWbZviAaxrMXgHJp5E0FAt0VcCUvfFRAVZ7Hw5lkD2bbNNkcVp+aZIvUBzzs9QSjc8c0UZr3j1x8oxj2EfWPSP6946Kq2GqhaMfnphnoI4EXSBW0Xr3EP2VPSxqG2PwRcqWieAZCDzOLw8HWDFBwVBOMgdR+FIK47c4fy8LItuGag0QFe2fdUCRtqz53LRePcVOj3gBb4qBrFi7tbRfDy05s3J3559fAIKYTz/KyxO2IRnEPT6+6s7fX15uHWMJR2hvk74qWrPfw5XEtxP1qOVIJG62nqsGtjNZ2+W2WxqW/mTrkk9WuSAxW0BMVmeeNG0fwJ0NlbBzjIJFNjgvBNpOzQ6pu50C8IA2FHo682HGEriEotaUsM1qdZsFfVC9EYnAoIwPMRq0VfzSEavjKyaXsV+8r4DTS2pysb3zJlAMpdB5zd8EMT70UXJNLMDEpeus6EPEX3UDxrUpPv2QvDM0ZQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB6717.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(7416014)(1800799024)(261022075727099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(11063799006)(261009223027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009221227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?mNZGAp4dE7p1W+hlaYUQh296VCBTNPFYEjW6AvahcZgd2nQb4zyvDzih8Wpm?=
 =?us-ascii?Q?DvBjWikigU9TTwJVl2V/8H9B7lIZ92EL0gLGGZ53hWUrOOdBACDxROhnIh/V?=
 =?us-ascii?Q?1vGJDwW+TzqBTKYAL/NW6txiyVECS6utitA6aIe8z1ZlGvUW+MHUjSz76rnG?=
 =?us-ascii?Q?Q0tUMvSX2ZBsvWaS2EK4pq5yYmSUjee9chFteTw/Y5DwjDyj17Vbrj2G+hQT?=
 =?us-ascii?Q?AfUCg/dbl76gt4dEE639LSCLSmo1HPITDdLArEyUDLXvigyXtq/xxlFduBDE?=
 =?us-ascii?Q?hkIEbLdfzq0Q5IqBK6/bfWxlhw1cZaXn8XxxP+apeWbz/nUm9kB21MfYyzmP?=
 =?us-ascii?Q?AWIYHqjQ5gmkY/cOn2MXe8y/34UCL725AmbAWZd0c0B9qFJ6gZDDffKPo+Xj?=
 =?us-ascii?Q?5wUec+lKnqqWMdlZp2k1nfCrqDPzCNYyTHkYP+Fa28Bilw+O8BjlxJC+no0Q?=
 =?us-ascii?Q?mWq+n3Css3WEfrTYadaquLrujA2UP1+N8m62qfchjAuJGDfXo2yeWY+1uGK5?=
 =?us-ascii?Q?qHC12K1q41KvbPj65JMcU9fYwT3EdQ9OK9hiDWwP6Q+OLD++zbjfjXYZViRf?=
 =?us-ascii?Q?FTuDwjSve2NDBVlzLtfECKaZ80gO6gKl76+m/1/rk5qsvj7NoAde5Jlgpe26?=
 =?us-ascii?Q?eX6ETtcrZg5Xgwgm3yN85n4K2MdvCxIIxW4nNwqNVC26EziGRRT9e0aOjicu?=
 =?us-ascii?Q?dcWsZKYX7sNMVYU2fL5mIaoRyS0Pra1LrIdFc1i4LjYx6Qrd8LirvhiSU6WQ?=
 =?us-ascii?Q?jVbTIo+mY8msn7ASNGcSrsldM3O0RokkAzOs6MRmIn2HKvVEe0UVh6sNZuLK?=
 =?us-ascii?Q?4muSCiHSHGtWnvU23q6jVch1NGaDnbE5rS3OW3qsVL8Wahxf2i8Z5RpzL4sJ?=
 =?us-ascii?Q?mDpCTWqJf4xnmAbwZsKm4qUbdfwT0vp+nUCWbV/LUD3/NyW9nosIhELC4fJm?=
 =?us-ascii?Q?NFr+RLFNfpowRcyJEsDTwrBL5umi/yYK+EbtFA0l6CwuPZTrscztBMuhXYSj?=
 =?us-ascii?Q?Ea7ne04Gz9F2UEfsWVwfFJ62I3i92Z+IZSsJwqjVutOjJaNdXJKmkCJA16Cx?=
 =?us-ascii?Q?Fzv03h4c7SOcR3Ive6VY4mwoNhRrzDXNg0dzorS7Aop3aAkmSBTSSQHeN2N9?=
 =?us-ascii?Q?0hlatHAse2PXQdip0X9ym6NpUhkA1weyKYh8HaQSUb7abzB8QC2o+k4SG3IF?=
 =?us-ascii?Q?4H/tLHUBzZAmLBuqG08U3z0QO+tzk5tNIF3hTc5HcIDMD53uWAUBwFEQ0Srg?=
 =?us-ascii?Q?qDSaqh7/9xjw3rJ2My2L44aXvDx8RBlMQNyR1qs3qkYShfZh5YvSIryDG/ep?=
 =?us-ascii?Q?cz57tpKPh74MP+W9fgJ0eGO5KsybGMQvB4jHw1XsumNp5px18ZLjG7d/1zXZ?=
 =?us-ascii?Q?uwSrG69E+ZBQUkFvQgqXXEc79hMmR9jX4ozMP8IWfaewvkY/eM56lHhtXDXC?=
 =?us-ascii?Q?OQcw86933jMAEfOkmMauExHgOlTJ72rAD7Jl8Dt3dyUgSmQZfp4+ZXdlEYe/?=
 =?us-ascii?Q?mhA/qmT4DViRFiRowxGAHp6It9z6QyBGy7qSA0plmcsVbCJtHRr5a4SWEsFM?=
 =?us-ascii?Q?ziAR6GeURTNSZG0i/2WSQI/bYcULSGyHaQ6hCqfZ1SjmPAzFqoxQfmtoPj0N?=
 =?us-ascii?Q?Ey7nH+3W4PULrvJQpDZ2gd8DrooCtalgwmAgr2hsYy0f+rJtSYO+6YkYMzWU?=
 =?us-ascii?Q?J3xhXaQ1ZhEDamH3M46XVIBSfpBsQvDVRsiGx7clTW7ju6GEn7izfDGqevHI?=
 =?us-ascii?Q?mY+Aa/4y8w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HmESwTxJ5mml96jETUzY5IwjH2uLmwQEZcQCON/c96WTsbPUR4uig/9NzU8lFvfMdLNB9BUQT/p1flHCjMTjq2nr7q4Fam+fyo+vuwfskk+M6AeV/Ow48bWONs3n7/ljxP7GjyHgKcaceaUaSPlUAZnT/Ni80k78c5aPeT+jxdZBthEWd5mhU6xb/Ug+93L9OEt/5+q7DmDWDnlQfdCwqBoPjN1ju7hg8hOLtFmlyoD2Wxy7aoEGyk6HVdwCDMpy9L62NbOcPusTgPM2ANwUOGvK0fj/4dcNDPw346Cg27wugrQKFuFTHPO0kR+58PnYKoWHQEm1AiMzISdRIXjZvw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB6717.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 45a0e646-377c-4c42-cab6-08df548fbc6c
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 18:27:22.8119 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3cMp1CbNyvTYF2c6SOBfc9FibCeE/zyCexbQufM05crmvxqWcMNMMuWXNMb/PzmJdFy2PzYl7/jwIq2y9fMrpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9249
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

> Subject: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not on=
ly
> hibernation
>=20
> This patch fixes a problem that occurs when doing a S3 suspend of a VM th=
at
> has a virtio-gpu device:
>=20
> The virtio-gpu device does not advertise PCI_PM_CTRL_NO_SOFT_RESET,
> virtio_pci_suspend() handles suspend-to-RAM through the same
> virtio_pci_freeze()/virtio_pci_restore() path as hibernation. That path c=
alls
> virtgpu_freeze(), which resets the device, and
> virtio_device_restore() resets it again on resume. Such a reset destroys =
all
> resources on the host side.
>=20
> However, the objects on obj_restore_list are only unreferenced and recrea=
ted
> when vgdev->hibernated is set, and that flag is only set from the
> PM_HIBERNATION_PREPARE notifier. After an S3 cycle the guest keeps using
> resource IDs the host no longer knows about, and the first use after resu=
me
> fails with VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID for SET_SCANOUT,
> RESOURCE_FLUSH and TRANSFER_TO_HOST_2D:
>=20
>  [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203
> (command 0x103)  [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]]
> *ERROR* response 0x1203 (command 0x104)
> [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203
> (command 0x105)
>=20
> Whether the objects have to be recreated depends on whether the device is
> reset, not on the kind of system sleep. virtgpu_freeze() always resets it=
, so
> always unreference the objects before the reset and recreate them in
> virtgpu_restore() and on the freeze error path.
>=20
> This leaves vgdev->hibernated without users, so remove it and reduce the =
PM
> notifier to the check that refuses hibernation with virgl 3D.
>=20
> Fixes: 78e434bdc0ab ("drm/virtio: Add PM notifier to restore objects afte=
r
> hibernation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>  drivers/gpu/drm/virtio/virtgpu_drv.c | 15 +++------------
> drivers/gpu/drm/virtio/virtgpu_drv.h |  1 -
> drivers/gpu/drm/virtio/virtgpu_kms.c | 16 +++-------------
>  3 files changed, 6 insertions(+), 26 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c
> b/drivers/gpu/drm/virtio/virtgpu_drv.c
> index 52c174f9bff7f..32d82da93bc1e 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
> @@ -185,14 +185,6 @@ static unsigned int features[] =3D {  };
>=20
>  #ifdef CONFIG_PM_SLEEP
> -static void virtgpu_hibernation_restore(struct virtio_gpu_device *vgdev)=
 -{
> -	if (vgdev->hibernated) {
> -		vgdev->hibernated =3D false;
> -		virtio_gpu_object_restore_all(vgdev);
> -	}
> -}
> -
>  static int virtgpu_freeze(struct virtio_device *vdev)  {
>  	struct drm_device *dev =3D vdev->priv;
> @@ -205,8 +197,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  		return error;
>  	}
>=20
> -	if (vgdev->hibernated)
> -		virtio_gpu_object_unref_all(vgdev);
> +	virtio_gpu_object_unref_all(vgdev);
>=20
>  	flush_work(&vgdev->obj_free_work);
>  	flush_work(&vgdev->ctrlq.dequeue_work);
> @@ -231,7 +222,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>  	return 0;
>=20
>  err_resume:
> -	virtgpu_hibernation_restore(vgdev);
> +	virtio_gpu_object_restore_all(vgdev);
>=20
>  	drm_mode_config_helper_resume(dev);
>=20
> @@ -252,7 +243,7 @@ static int virtgpu_restore(struct virtio_device *vdev=
)
>=20
>  	virtio_device_ready(vdev);
>=20
> -	virtgpu_hibernation_restore(vgdev);
> +	virtio_gpu_object_restore_all(vgdev);
>=20
>  	error =3D drm_mode_config_helper_resume(dev);
>  	if (error) {
> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h
> b/drivers/gpu/drm/virtio/virtgpu_drv.h
> index f3bbbe4468bf1..98c05ea49f389 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_drv.h
> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
> @@ -289,7 +289,6 @@ struct virtio_gpu_device {
>  	bool has_host_visible;
>  	bool has_context_init;
>  	bool has_blob_alignment;
> -	bool hibernated;
>  	struct virtio_shm_region host_visible_region;
>  	struct drm_mm host_visible_mm;
>=20
> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c
> b/drivers/gpu/drm/virtio/virtgpu_kms.c
> index 1d4d3bf46a202..b113c7a0f524c 100644
> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
> @@ -145,19 +145,9 @@ static int virtio_gpu_pm_notifier(struct
> notifier_block *nb, unsigned long mode,
>  						struct virtio_gpu_device,
>  						pm_nb);
>=20
> -	switch (mode) {
> -	case PM_HIBERNATION_PREPARE:
> -		if (vgdev->has_virgl_3d) {
> -			DRM_ERROR("S4 not allowed when VIRGL is
> enabled\n");
> -			return notifier_from_errno(-EPERM);
> -		}
> -
> -		vgdev->hibernated =3D true;
> -		break;
> -
> -	case PM_POST_HIBERNATION:
> -		vgdev->hibernated =3D false;
> -		break;
> +	if (mode =3D=3D PM_HIBERNATION_PREPARE && vgdev->has_virgl_3d) {
> +		DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
> +		return notifier_from_errno(-EPERM);
>  	}
>=20
>  	return NOTIFY_DONE;
> --
> 2.56.1

The reason the restore was gated on hibernation only is that the
original intent was for S3 not to reset the device at all, since the
host resources should survive a suspend. Dmitry raised the same point
when my old patch was posted:

  https://lists.freedesktop.org/archives/dri-devel/2025-July/514490.html

QEMU can do this today with "x-pcie-pm-no-soft-reset=3Dtrue", but only
when virtio-gpu is on a PCIe port, since QEMU only adds the PM
capability there; on conventional PCI there is no PM cap, so the kernel
cannot tell and always resets.

I'm not against restoring the objects on S3 as well -- it's clearly
needed for hosts that don't advertise NO_SOFT_RESET, and on hosts that
do, this code is never reached. But shouldn't we also look at fixing
this on the QEMU side, i.e. have QEMU advertise NO_SOFT_RESET for
virtio-gpu regardless of the bus type, so that S3 doesn't destroy the
host resources in the first place?

Dmitry, you raised this originally -- could you chime in on which
direction you'd prefer here?

Regards,
DW
