Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51128606A32C
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nxunk4n6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFFB210EBEC;
	Fri,  4 Dec 2026 16:57:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56F3110EC10;
 Fri,  4 Dec 2026 16:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796403420; x=1827939420;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EQnf3VdoOyXEEKSvgyaYLw2rPNIpHxGowm/i7bJfeYM=;
 b=nxunk4n6d6ywbCAOy6Bb/8nphiRWzvjEg1q38/sx2KpFVg7VfwBEmWs/
 9pWb7vSpdzH1whG7dkIyyzyx5CxzCnlZOnvPv/EhM50IZwGsKR9tm+66N
 YsVPZPqvqJd95yPvZ85QYY18bBBRhWlVX3OGVK0mCXJ1Bo/urSZQMF1XS
 /emKiuJpx0VeEMa6/NYvJKrlVT1o0fwSXvPnNNetfPZvxETu4dQXDuFmG
 9GOcryEj43rWQe8M9iqKok9ctJeJMXRh9KJYtzLROAzliCp2+7nvgSRfc
 4vJBS2H7jYf6386Hy6zsTBc522oH9tv6VQ57YRoWtccVaTGZYlfktT3fc Q==;
X-CSE-ConnectionGUID: dgJG2/a6Qxu5mWpxv3HKWw==
X-CSE-MsgGUID: zg5uCfHnTimFtpR7Ykdu7g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5276232"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5276232"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:56:59 -0800
X-CSE-ConnectionGUID: HeRFbWt5RmCIqwXXJQWPFQ==
X-CSE-MsgGUID: SdjYIEc8Qhq1WD4itDWJww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14326921"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 08:56:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:56:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 08:56:58 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 08:56:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FtNbFQixM0Cli6DD1T/C7JZSxSrTFeNx/sbjqEQm+Z+4Fk6aJTsYnDfji297TuRh+Vxggq7jGqc4wp8zVCH8X/4bDjddT79FQI+IFw9qodQmo3OvfDJBVDVDZWz2T2zKJePWax87iVYXRjBuwdWzKN8GYvpzsG3rfZy6n3QESAnc/IVVXqt8p9LA558nkzIAmlTMi41JJfyDJHYK8Vg7BMOJmNT1YbCicn/Kgii1Ws3+wXz3ySlSQpbgKsArTu1WfvEiISGQMkdoNCGoVXSIOrCklKa10lxoupWLxLzny4TYnCqLMgii8osRcHjL6iKEOASvHKWGfw3Nrx0f1HrMJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EQnf3VdoOyXEEKSvgyaYLw2rPNIpHxGowm/i7bJfeYM=;
 b=pu4M9Kp8PHs9y8090CMVx1mtzdexfPwqKXzBYY/ad9voYeZmWezlOxo0ZInSdtGb/+C0mC7XaTaoEZPetj6IDcle1f4CtMd6aSFosqZD08+ADbiQxuVpicbiAPLDhfV/xyz3llkPW0euUxyObYQExXgR47tcON4T7OexI9EjICKPq4RJb/wKQnZuCwx/twgPIWUy2gUEGR6+crn2sDnuWcY5/a/YpqWDlGkNTFjnuN9utS/iwf5Afu/N0wHhA6zJa6sAUEjFnqVZDb7L7Bih47izgKlzVSpdvBydGdatt3VOtS9mOP9i1CBq5Ys1YzAPtJS8LYx//uwna1g+kiODQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by IA3PR11MB9181.namprd11.prod.outlook.com (2603:10b6:208:571::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 16:56:55 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 16:56:54 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: Maxime Ripard <mripard@kernel.org>, "Nikula, Jani" <jani.nikula@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Linus Torvalds
 <torvalds@linux-foundation.org>, Dave Airlie <airlied@redhat.com>, "Simona
 Vetter" <simona.vetter@ffwll.ch>, Joonas Lahtinen
 <joonas.lahtinen@linux.intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, =?iso-8859-1?Q?Thomas_Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>
Subject: RE: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Thread-Topic: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
 maintainership
Thread-Index: AQHdg2abhFvTnPOUK0yhzJNr6C8vpbdMntOAgAB49sA=
Date: Fri, 4 Dec 2026 16:56:54 +0000
Message-ID: <BL1PR11MB5383F9E2BF567352B89B8005F44A2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <axKJOZiBEbKyIBIO@houat>
In-Reply-To: <axKJOZiBEbKyIBIO@houat>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|IA3PR11MB9181:EE_
x-ms-office365-filtering-correlation-id: f995d066-94c5-4ca7-a8ce-08df522799e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|7416014|1800799024|11063799006|4143699003|261009221227099003|261009223027099003|22082099003|18002099003|261021123027099003|10067099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: FbWN7lgakHvQij+RsGRi9aUR+oZs5xokb3DbWIgzdtT+BXSQGlffZNM30e2dqk5Usi21KJQJteIRDeILlI2JOP63E2drA/uOXe9eZvvnNiNu+mUPA58reyfzoy6U0fV6+NHwi34W49oltB7QPg95kH31VKwnKKEuuuTGzfMmz1B0XPhyBwaQyPXt4x2c6V0+FuBhjOsKCeq2uGokgcvGqObwohfJMwfjJgSXLEyyWGCfBmqnalrygaXBWAU2R4kZIwG+IpI3OXVRJlczL1Qd+4qgvKwXz12UWChbV9awPNPjptZr38sJQc2jC8p4LeaUyle3XSimVN0lwauJnoDjJFnEqMRXLtnS6UjbkwYG78PcxvhPd4S0JeC0GbvLqqQv2MtbG+9DS0n7Co3EIC1EGLo9pcpg9K2KdmzfqXMNCsddREz5CtpK5VQIrZqmkg7pqC6ZeAHmQkxKHg71v7Mh/WHL/2lw4DrPv5aZt9WwuJ7G8peNgBI8L/M/dlyi65uF48YwwiJ17JuxLOJuu1Om1jmUqHFtuM4kcbVvv+JSDrl/G62MwUd6sXCcJu6aourgLDDhokCxtHDb7wBmQ6SanMpWtYv9k8UUx0brkrIdJR9lGbYeNNRDcULWn6pSRXI/L6ob/OH19BCu4mYNB2cFxLg1PaL2JTsLaeQkM2mPjmQmif4rEYlhz9EZC2KfPOn0
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(7416014)(1800799024)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(261021123027099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?Z7PgZJuinK+4gXuXrAa6okypTRNkmJa46uTirh90Q8W0oV9HGa1p0V/2aO?=
 =?iso-8859-1?Q?vB3LoodqMOpCUdjNCiTqlew7EsiPN06X8aIDPgEK939R7Pw/vxYo2wW1ms?=
 =?iso-8859-1?Q?R6J0sZMZlwMBfZg6cf3JE/7pex20MGSHSwIk4P/F+8IVE5McA4gqfp2Vhf?=
 =?iso-8859-1?Q?O/vxyIup406DsNq/RODIegmh58P7ci21N8kfESO8xI56oiKSJ7XF7VhoF+?=
 =?iso-8859-1?Q?DYo7AcMg3Lp1nrfZWtHpUmNHzknAeQ+Zprvso//EUAZuYViuFXvJo1fosk?=
 =?iso-8859-1?Q?swll9wFYZkbHHOSnDU0J3tVdQYvWs7rHpBs1B4hhz9vRNID4snp4Nd6Dsa?=
 =?iso-8859-1?Q?H9C3W4PA5vzqj6J2gcMXPsC0Kx+6P9V57QP3F3PdqyIyixWLeoCkdJAH8U?=
 =?iso-8859-1?Q?rvLTHB7rfV3uVk4l57naBCcXSzr+9ta2s/Vapk6cBGBTF6alNaYaaA4xF/?=
 =?iso-8859-1?Q?oBqrkJ3dNScYM1GBx6vDd/QofXkcGdanvS8Sg+ZeDtVDCvM1gNZACNlcrf?=
 =?iso-8859-1?Q?33yZfwTgL5SeBAjrJEiEPSPSeV9297tYkbcfohR0rldqmc69ld78bneMAk?=
 =?iso-8859-1?Q?Be3OlFF3YSQ09fDngvFzPKv0wDNCJ4fCSaoAzjtB0KSLuvv0PC5Pdsv+FL?=
 =?iso-8859-1?Q?FI3MIsDdf5/87ohWS3DDkXrmydTtAiVC2HPREMDfRBQGJzZFdyMDEleBo6?=
 =?iso-8859-1?Q?McmALLfA5LukxaPx9+hefbEYl6cEMtnV8HUQLptOyTp9A32DVR3SWBWUto?=
 =?iso-8859-1?Q?g5dUHHomVDyyuNCVzwLTg9KPMvG1v/TZ+kFVAOuXUEn964PT8lTpoHhOhY?=
 =?iso-8859-1?Q?7+AkJEPtp2rDfnvHdm8+6YGSko2yk+84yjvDjwzlubKZtsQpN+fgns1qV/?=
 =?iso-8859-1?Q?RNaJFnGvJ/+UUnZClCnvWHb0r1/xilGXiOtyj2tBCfEnvsi1fLq8jB7TUl?=
 =?iso-8859-1?Q?ikWpSDbHuLIwtURRB0cx7QB2oExqEjPD2P1+KiPqTJiMf9YQsITPCoxzFW?=
 =?iso-8859-1?Q?Lm6GV8g2hLiopnGH9yzDGM06tkDFvisBLjlrrY+6zOaHxDXSzRKSgRmGzK?=
 =?iso-8859-1?Q?foLZGoXmM6PCpRr/jQYLYBelU9RdwT5jIXsVTpgsAhms5a+YBsIpQzGmsU?=
 =?iso-8859-1?Q?ukuk4iyyoOJ6fN4DDVzDtjWx+x45qm2k40p8WnbBsX48w855cgqe8MY/sI?=
 =?iso-8859-1?Q?LO7HkcG2F/3TOKLKknUxRRC45M2IHGyc5nfWenaOGua+R8szO9TB5TFC0v?=
 =?iso-8859-1?Q?PTlyyufaVvh/ZnH3Sr46zEwU/Nl7r7Sslga9AoLsdzRcuOkmvycXMZpBp/?=
 =?iso-8859-1?Q?i+6ZCBplhEWSOC9gSvx0kegqaiPoJNY9OAeddHY8+yQwhDa0i2/WV3b5RX?=
 =?iso-8859-1?Q?e+f/j5gzOPMXu31lrulqP5KlAgE2CIXZ/5puEPYA1sn/XQQY08e0wEYp4Q?=
 =?iso-8859-1?Q?xT9B/XjZyCMe8a9LInrHIonrkUvdaBgBhC2PcW47Zge+QcwSsSTcYzVMZC?=
 =?iso-8859-1?Q?qQG8lrgTCsS/4vbn9wgiUE4KtNZjBimgirYnkz0zjy5R6B3JJJRVjvVBVm?=
 =?iso-8859-1?Q?PgMcyoQJ59/Xwtmfyvfq/Dm9Hws6xmUpy1QQk+4qUnBbIma0FK6HDFlSpE?=
 =?iso-8859-1?Q?YSVqe6z8pviKWgAqanzWnaSazByR8JzMQNi5lf+qC55svjIgnNUETPRfzs?=
 =?iso-8859-1?Q?lTUX/xrfMx9evW7BHJH5VorFctaqMYa9AzO71yCpXTDT8NQGuDZ+qH4cLr?=
 =?iso-8859-1?Q?lEU+VOQWJbi3vAw2ooIb+5h3vvzwo2epy/vTSG+bUkSBKlgOm8Y3UnwS+z?=
 =?iso-8859-1?Q?f1AuttyYHg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CJTP9oXoH/9kNXoS6SNzSsMgH+PSAjgXIFlfWtiTVFljfkc+oNjDyEkQbUjFipTTbm8t/keBHvcBuDgOiFbmz9H5eg7CxVdL1BL1Y+eWwr/WW6ccLJ6pyErdargze8KZmFxraw3aPdPpNKlfHVoUNrODBeugW6dOcNXCEB4oZoKav9YXyysG1k8daaqVMBtbZ0TPKGHuYn+PZp+yRAxmYUA91T4UGi705xq/62gzzjKxmRz/YzZWDQfkp8Gscy0l2CO3pI5C3AKglkOR+7ceJpdpHGf8qUztw2h5Gc7IMMMC40EXsfsnvNg/nD6iMfIOEyACjjVisdxoL63Vi4KqiQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f995d066-94c5-4ca7-a8ce-08df522799e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 16:56:54.9200 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: e/KNBaB4WW//sWDrzUVUoCdW+oY29LVmCNp7pv1K6JhgTn3u5bnY2HsLhKAfrbT4GDS40oj2g1gxOpinVoeNag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9181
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Maxime Ripard <mripard@kernel.org>
> Sent: Friday, December 4, 2026 3:06 PM
> To: Nikula, Jani <jani.nikula@intel.com>
> Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org; dri-
> devel@lists.freedesktop.org; linux-kernel@vger.kernel.org; Linus Torvalds
> <torvalds@linux-foundation.org>; Shankar, Uma <uma.shankar@intel.com>; Da=
ve
> Airlie <airlied@redhat.com>; Simona Vetter <simona.vetter@ffwll.ch>; Joon=
as
> Lahtinen <joonas.lahtinen@linux.intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Tvrtko Ursulin <tursulin@ursulin.net>; Maarten
> Lankhorst <maarten.lankhorst@linux.intel.com>; Brost, Matthew
> <matthew.brost@intel.com>; Thomas Hellstr=F6m
> <thomas.hellstrom@linux.intel.com>; Thomas Zimmermann
> <tzimmermann@suse.de>
> Subject: Re: [PATCH 1/2] MAINTAINERS: Change drm/i915 and Intel display
> maintainership
>=20
> On Thu, Dec 03, 2026 at 10:40:10PM +0200, Jani Nikula wrote:
> > To break patterns, you have to break patterns.
> >
> > After 12+ years of drm/i915 maintainership, it's time to move on.
> >
> > Jani out, Uma in.
>=20
> Thanks a lot for all the work you've been doing over the years, and good =
luck
> wherever you go next.
>=20
> And congrats Uma :)

Thanks Maxime !

Regards,
Uma Shankar

> Acked-by: Maxime Ripard <mripard@kernel.org>
>=20
> > Fixes: 47f956477dc6 ("MAINTAINERS: Updates for drm/i915")
> > Cc: Linus Torvalds <torvalds@linux-foundation.org>
> > Cc: Uma Shankar <uma.shankar@intel.com>
> > Acked-by: Dave Airlie <airlied@redhat.com>
> > Acked-by: Simona Vetter <simona.vetter@ffwll.ch>
> > Acked-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> > Acked-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > Acked-by: Tvrtko Ursulin <tursulin@ursulin.net>
> > Signed-off-by: Jani Nikula <jani.nikula@intel.com>
> >
> > ---
> >
> > Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > Cc: Maxime Ripard <mripard@kernel.org>
> > Cc: Thomas Hellstr=F6m <thomas.hellstrom@linux.intel.com>
> > Cc: Thomas Zimmermann <tzimmermann@suse.de>
> > ---
> >  MAINTAINERS | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS index
> > eb441f2a371a..941e64018d3b 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -13381,8 +13381,8 @@ F:	drivers/mtd/devices/mtd_intel_dg.c
> >  F:	include/linux/intel_dg_nvm_aux.h
> >
> >  INTEL DRM DISPLAY FOR XE AND I915 DRIVERS
> > -M:	Jani Nikula <jani.nikula@linux.intel.com>
> >  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
> > +M:	Uma Shankar <uma.shankar@intel.com>
> >  L:	intel-gfx@lists.freedesktop.org
> >  L:	intel-xe@lists.freedesktop.org
> >  S:	Supported
> > @@ -13392,10 +13392,10 @@ F:	drivers/gpu/drm/xe/compat-i915-headers
> >  F:	include/drm/intel/
> >
> >  INTEL DRM I915 DRIVER (Meteor Lake, DG2 and older excluding Poulsbo,
> Moorestown and derivative)
> > -M:	Jani Nikula <jani.nikula@linux.intel.com>
> >  M:	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
> >  M:	Rodrigo Vivi <rodrigo.vivi@intel.com>
> >  M:	Tvrtko Ursulin <tursulin@ursulin.net>
> > +M:	Uma Shankar <uma.shankar@intel.com>
> >  L:	intel-gfx@lists.freedesktop.org
> >  S:	Supported
> >  W:	https://drm.pages.freedesktop.org/intel-docs/
> > --
> > 2.47.3
> >
