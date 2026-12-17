Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23222606A32E
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 06:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BQrjCRlG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86B1810E868;
	Thu, 17 Dec 2026 06:19:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C96010E6A1;
 Thu, 17 Dec 2026 06:19:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797488394; x=1829024394;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=u6/vljfoQnE48nnq9ZFhYyFQ5wbEWbH2u/KU8BZ7Pb8=;
 b=BQrjCRlGI8YCyZv8dfDFut7jGJKdyXqP+5VU2QQd7+YCYr4oboybxtJG
 j887eRNrQixhwDfjDAErkpO8ESn9UEOqY3K+WHJtxdxjVf3RVZv2EotM4
 SvlROzfT+xJfqcJswwMlf4xOB5VuCPZ2gHOeZbkCfp9mnA5TiHVhdXggJ
 A0k/bazYxCieeIhDZUTOrAAtGMssV5ktZ6yEW+jLMMW2bOH+akcJxaE4J
 +ZZUUUQyK+J8rdYi2TKHngz2+DPgv526Cl1VJ+nLweugVIwNbvY2+azOS
 QgRhBMY1BR8AVU2pHIT7Jjy0vLj02zcMGXALVGbH30jHxp3+DR0bKVOe2 A==;
X-CSE-ConnectionGUID: DDvohB0VQcCH8X9WH3B/Jw==
X-CSE-MsgGUID: zmvd6pGFRa+11CRFPq9XKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6520842"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6520842"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:19:50 -0800
X-CSE-ConnectionGUID: 5/44f+siQZqqRZS5gecNgg==
X-CSE-MsgGUID: GOLasi+nRcecSZ85tsi/sA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17448301"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:19:49 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:19:49 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:19:49 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:19:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=p5Q3NMMnhMag+UxIxicNd5jUaDI/Lzwr4wSL0kzS9MJNpCPKai8M27k/Fp6p8CaAyV9NQdciNZUusVpbaB7FfxW6WG5Nk23nES+Xle3Z5z2AjXzmwQGnRnfoYdNVSvAUkCbsCWbPYYxYzhv9D/2FtfO6DmpU7uR1G2yGCFYxuQ4qxBlslnZicjsgewAX+L+VodHA1vXpFG1vY0tY/1Id9mUEy4KWz/Uh8jmjkYOGAvladlneCllREFkYCoJuqPjuol6JYAWrd1YPJOx3h3zMnV48PAzXClXmsHnOl+2cP3SOi+0100ZU5GoiTD3/9igiowF0Wq7SPcj5GDgMwPc/Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6/vljfoQnE48nnq9ZFhYyFQ5wbEWbH2u/KU8BZ7Pb8=;
 b=fit9KJ9RuTEKdaKHlMbqzy7iUupcTfG0hTDjwij+7yaZBEZqZIAansJX0QfJMWk/ajKrSFreAzQKLCS18RdCzZWggT9XkiRGb255nh6XxO0W3WBuPbFoKkBVdMs+o9+gv/Dt3oxIRHcLM+TFI3IFhiq9ZIPN6r6DN1XyV20IvkIog2yaDsPgi+NNS+vGaT3VS4d8k0ICpGUDWknGDqZwKTIHvqRTlIf8dKyO8OlKCOz0wgpPpoRucQn2z65Y2kp1MUNokRxmFV0t3w/XlTpQ/cRXfnDLfqi6sbRTE+CxnX2Z1conqKKaiTaiXjOlOFgjfMug4PLOMwUxsWEEtWqpdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5456.namprd11.prod.outlook.com (2603:10b6:5:39c::14)
 by DS6PR11MB721915.namprd11.prod.outlook.com (2603:10b6:8:4c5::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 06:19:46 +0000
Received: from DM4PR11MB5456.namprd11.prod.outlook.com
 ([fe80::62e5:4a7c:f965:9082]) by DM4PR11MB5456.namprd11.prod.outlook.com
 ([fe80::62e5:4a7c:f965:9082%5]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:19:45 +0000
From: "Lin, Shuicheng" <shuicheng.lin@intel.com>
To: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, Natalie
 Vock <nat@pixelcluster.dev>, Arun Pravin <arunpravin.paneerselvam@amd.com>,
 "Auld, Matthew" <matthew.auld@intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, =?iso-8859-1?Q?Thomas_Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] drm/ttm: Don't warn on oversized page directory
 allocations
Thread-Topic: [PATCH v2] drm/ttm: Don't warn on oversized page directory
 allocations
Thread-Index: AQHdeZ6/7xp52b9J/UeaSwsMBETrm7dg6Lpw
Date: Thu, 17 Dec 2026 06:19:45 +0000
Message-ID: <DM4PR11MB5456013BDC3B56D83519821CEA5D2@DM4PR11MB5456.namprd11.prod.outlook.com>
References: <20261121095703.1571697-2-shuicheng.lin@intel.com>
In-Reply-To: <20261121095703.1571697-2-shuicheng.lin@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5456:EE_|DS6PR11MB721915:EE_
x-ms-office365-filtering-correlation-id: 052428c5-a3b6-4bca-1b0f-08df5c05bf05
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10070799003|22082099003|18002099003|38070700021|10067099003|261009223027099003|261009221227099003|261102123227099003|261102130727099003|261021123027099003|261026140227099003|261021135927099003|261028144727099003|261022105027099003|261021121427099003|261026121527099003|6133799003|56012099006|11063799006;
x-microsoft-antispam-message-info: 9jOfPH/YI/kuM6nyYaosNI3Okr4+7joAFPkGKOMn+JFC3qeQYqNqC16wtJkgJ3EsW7ep86Jc6Vjvl3E++P9zFZ0yXTVRXtFfzVMfwjwCXl+HZc7fv8QNGFnhqjOTxiEIdNNZBOIT5KWF/fvNu4T3+lOPYFRf+N+t21pLXF/kjnF+fnnLBwU+gY4DpqBjZQ0F1ITNGixDWmEwr0FKphdkCz6ctX9HvHqZSbaOhCA2sXzV9n89fJD1KlS6awJ5oSa/0xsQE+pkZAV8llzgaoju8RttXJ0Jg5sFSmCvU+LKGB19JRhMiUpEttLuNXRU8kKXwl8kyG991KPgfUgiFu6KhL4zveGCuZ1R1jP+y9vy2+lfawUkiIX6yia73z3s7ZahtuXywjcuk4QyZ37UBXKZO6y0TTDj0cYopo9+Fp7YNn6Z+77oG4kjO7v+mtkvgOnRD6gPW/FbDkFDnJ2/QWG3wBxU/mqsEhsKBRZSBt+tec1zMoeStoVHq6mlUunaxJ/946wgkKRPBPrEuSx/EpJWObtgSUy894iX6WTCE8TBl468kLf2XAjdHluGQ30XODaiMcsuTDskfdB6RoCxwd66/yKWjBfAnbGOJY6a1V7WRumt3YYCY8PC9gP2jq4sVjx3YaQUYm9OtIv5zVCdrDe30SyyOJRKnXulsEbwiAyLlJk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5456.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10070799003)(22082099003)(18002099003)(38070700021)(10067099003)(261009223027099003)(261009221227099003)(261102123227099003)(261102130727099003)(261021123027099003)(261026140227099003)(261021135927099003)(261028144727099003)(261022105027099003)(261021121427099003)(261026121527099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?bbP08NuLHuKUxSD0I1vb0GhBDD1e/xw7PzfcOtkjS9Vv8frXGjwnX5H73x?=
 =?iso-8859-1?Q?oJt3UO4Hg+nK9kQcwHKYPzoGo7VMYHmKVsYTX2lFr/wfBsx/JtihyVkcHw?=
 =?iso-8859-1?Q?MxfXgLXDyNRfMl1Dx49pm6j/5OrPnVRWtbXoe00muZj5z+idJb0JCgX6bT?=
 =?iso-8859-1?Q?HRiAzOcU0MMp8Y+GDhoOqkp3/6qkby7qiWfaNa4lCBUkiS1c0WGinlCwVW?=
 =?iso-8859-1?Q?ytUeei2jSihaDQhCV8mC8Z1Cff0JXwosbUevZ0ymI0V422pwY//6WRXCFU?=
 =?iso-8859-1?Q?sYgBmi8el3PlfsdE6JOJDpj9dXoG8ObKUUKysHsY57iCf0xnJ47IxL0wUN?=
 =?iso-8859-1?Q?8k1eEAnSvZjPNPaRrl4z+c9DQnrad3uPDaF6FhnPcao8txy3CMFV0svaAz?=
 =?iso-8859-1?Q?0trJ1iTp8CFL9hedDgoX6H5sVrI2OkJ/LQu4YPp3FAXUl5WS1ebVoRQQYt?=
 =?iso-8859-1?Q?XeQ+ML15qRjxpEU7vmLgqtenRk3unBpliUqMbKgLOTz1ldPpKna/pLrJQ8?=
 =?iso-8859-1?Q?dXmZ1uLqNUDqd2DazAuNwYI4pzZW1VbQPkN4wcz4kqmzBxHn0UWbf7o+1i?=
 =?iso-8859-1?Q?cv4cO2JE6azJk3cJSw1hUPyZw11lC3bdKK59wXpSzO5Gc9PeNF/YlKvO96?=
 =?iso-8859-1?Q?i0Ezs7N92qTXtGnWQFih8iTXF68VUOFJpiLWyg/3XxDr5b9SV4+UZHaY6z?=
 =?iso-8859-1?Q?pzOHgRch8eGYcGOlqEf49HtDt+7MWS5it5MGBHQPxumcoTzraVYpbT0Ixw?=
 =?iso-8859-1?Q?aPpDnTcz19VOGFOYmwvjszg/Hui/nSOyxeYddqoqs95vOtJORhu54znjW3?=
 =?iso-8859-1?Q?rBcBNqccexXxfA+YmApKEXgQ/MNMZwo0BxL68c5ioyh98ZsHTYl701qrhS?=
 =?iso-8859-1?Q?iyyHZBicGt93I8VBvntsMmyXDSBkOKRzsCjzz+v7lFcgqdUB+OS9Fd7cK5?=
 =?iso-8859-1?Q?bZe2xmEXr08Jd5bV1lWBCUU4ppLG046VJxz6J8GTnkjS/93uiOJJOPlLD+?=
 =?iso-8859-1?Q?pV4QoerzcXfis9pi8IFSb8sn9mnJN+qb1It8+eQbbt1+HPDBhUegB6fDVo?=
 =?iso-8859-1?Q?E8AGeEpL5RNUqDo/IfL+u6hXkS/A5tBsaoHr6pd3RWey2KSZYOIKTQn5q3?=
 =?iso-8859-1?Q?1EGJAOH3W8ZzRYRQwnCPNh+8bGqIltUV5I5jZkICjM8WOfVGBnhKl7BJXG?=
 =?iso-8859-1?Q?L+xmVCakQ7XZIXO2sWwwPwA8SiOx/v25ujFCrOZFbTdTQa5harojSe9mxu?=
 =?iso-8859-1?Q?hmc7CD1ua3MpBjsFAflg+Yzzp1gZNDlge+BhhY68ztthssaiwmjkYzqL0/?=
 =?iso-8859-1?Q?LT537PONDYhdIz0VM9UWouelLbDwd7XzPi+t8fZzcPO55lGRUhNVSO28LL?=
 =?iso-8859-1?Q?2oI/ihdFcx+mlpJjXjadqVbWTnVbMWUoWKtk5CuzKr/Li9CUYTcZkMz7NS?=
 =?iso-8859-1?Q?RZiV6g+0ufSCSY0YovEYIobhDspXGxQjPguLfJ0+ZHAXV/AdpKLw4+IPIL?=
 =?iso-8859-1?Q?YPg1/nhp9O2+F/FXbHBPoNXF9wm1wFoYctfyd+NUW0fFRcSLfn0ipmS+kV?=
 =?iso-8859-1?Q?pW3F5HMHSOmd8Zvy/lbSWvgmH02pSN/7+YCbiRfHB7sLtA2Q9agZGThZDH?=
 =?iso-8859-1?Q?Mq4MqcABOlCeTrjSBzSquTyLpsAFsrgSWTA6UGPdcTZRMO+Q5cE1W0Go/E?=
 =?iso-8859-1?Q?JhY5WvhyfNyxdYunk86OynXESpRKi0caYPkSghJS/5mHyKFDLArxjTf8i+?=
 =?iso-8859-1?Q?jD23QT/RR3RkL2j5OZ7CNoHB8HhWsBwcJBuKBjm3sAQTJv+LsGLuCrT8mt?=
 =?iso-8859-1?Q?tQjoe+vp+lsv2GJZpQ5Iw1eDhEewVvKbR5+CZkHsu1BWEPR3f2SjMg5TAp?=
 =?iso-8859-1?Q?bu?=
x-ms-exchange-antispam-messagedata-1: mxEfkdXXtIqqvQ==
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: EUsjFMyLv021oEpUSilTqosHuplBQRkLbxLIMtqER3pUmKa6MNr94S3ku7z6bXtvwFOaszYfSzWirrkmLkEdjitrHnZfl/yqDM+Lvrjz2IDsByZYjwRnB5k/gwx1JAxzmJ8yBxKUen5JLK2aV4muUK9AxWAgTuPzF9UDO5/TUmkgnBkTy2sJF7dQTq9nFnFQEAsnZPsA9wAoSb2hkaYyCCwTFJ4jtPKzWuWR04yZ5T3+oHh7RaPZS1Q93oWg1Suscik9K4O117xkTuzukhrcr3QCk6qzGCQkZgdcApUDykg9TI3obRj58KLY4j0xHvD4DQDOT1OCMqoQREOath5Xzw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5456.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 052428c5-a3b6-4bca-1b0f-08df5c05bf05
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 06:19:45.8685 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SjZY3LZneCJC4zerVTR7HmCIZ2bCACr46kPBKV8y5i/fDc3+462du3sUSnf90EGR0GgcMK/4RsdXP/1u/74t7A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB721915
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,
May I ask review of this patch?
Thanks.

An IGT test case is created also to trigger this warning: https://patchwork=
.freedesktop.org/patch/771918/?series=3D179275&rev=3D1

Best Regards
Shuicheng

On Sat, Nov 21, 2026 5:57 PM Shuicheng Lin wrote:
> The page directory size in ttm_tt_alloc_page_directory() and
> ttm_dma_tt_alloc_page_directory() comes from the user-supplied BO size.
> kvmalloc() warns on requests above INT_MAX unless __GFP_NOWARN is set,
> so userspace can trigger a WARN (or a panic with panic_on_warn) by creati=
ng
> a huge BO, e.g. a 1 TiB sysmem BO on xe with DEFER_BACKING:
>=20
>   WARNING: mm/slub.c:7144 at __kvmalloc_node_noprof+0x665/0x810
>   Call Trace:
>    ttm_tt_init+0x1e0/0x2b0
>    xe_ttm_tt_create+0x2cf/0x4b0 [xe]
>    ttm_tt_create+0x17c/0x310
>    ...
>    xe_gem_create_ioctl+0x70f/0x12b0 [xe]
>=20
> The failure is already handled and the ioctl returns -ENOMEM, so pass
> __GFP_NOWARN to both allocations.
>=20
> v2 (Sashiko):
>   - Also pass __GFP_NOWARN in ttm_sg_tt_alloc_page_directory(), whose
>     size comes from an imported dma-buf
>=20
> Fixes: 7661809d493b ("mm: don't allow oversized kvmalloc() calls")
> Signed-off-by: Shuicheng Lin <shuicheng.lin@intel.com>
> ---
>  drivers/gpu/drm/ttm/ttm_tt.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/ttm/ttm_tt.c b/drivers/gpu/drm/ttm/ttm_tt.c
> index b645a1818184..7d6c9247507b 100644
> --- a/drivers/gpu/drm/ttm/ttm_tt.c
> +++ b/drivers/gpu/drm/ttm/ttm_tt.c
> @@ -117,7 +117,8 @@ EXPORT_SYMBOL_FOR_TESTS_ONLY(ttm_tt_create);
>   */
>  static int ttm_tt_alloc_page_directory(struct ttm_tt *ttm)  {
> -	ttm->pages =3D kvcalloc(ttm->num_pages, sizeof(void*), GFP_KERNEL);
> +	ttm->pages =3D kvcalloc(ttm->num_pages, sizeof(void *),
> +			      GFP_KERNEL | __GFP_NOWARN);
>  	if (!ttm->pages)
>  		return -ENOMEM;
>=20
> @@ -127,7 +128,8 @@ static int ttm_tt_alloc_page_directory(struct ttm_tt
> *ttm)  static int ttm_dma_tt_alloc_page_directory(struct ttm_tt *ttm)  {
>  	ttm->pages =3D kvcalloc(ttm->num_pages, sizeof(*ttm->pages) +
> -			      sizeof(*ttm->dma_address), GFP_KERNEL);
> +			      sizeof(*ttm->dma_address),
> +			      GFP_KERNEL | __GFP_NOWARN);
>  	if (!ttm->pages)
>  		return -ENOMEM;
>=20
> @@ -137,7 +139,8 @@ static int ttm_dma_tt_alloc_page_directory(struct
> ttm_tt *ttm)
>=20
>  static int ttm_sg_tt_alloc_page_directory(struct ttm_tt *ttm)  {
> -	ttm->dma_address =3D kvzalloc_objs(*ttm->dma_address, ttm-
> >num_pages);
> +	ttm->dma_address =3D kvzalloc_objs(*ttm->dma_address, ttm-
> >num_pages,
> +					 GFP_KERNEL | __GFP_NOWARN);
>  	if (!ttm->dma_address)
>  		return -ENOMEM;
>=20
>=20
> base-commit: 61df0d1929e7e99d38404a1be02c461a8f6a3f5a
> --
> 2.43.0

