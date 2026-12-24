Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C944606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 04:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=g6LMszP/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5801810E088;
	Thu, 24 Dec 2026 04:03:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 97BAB10E032;
 Thu, 24 Dec 2026 04:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798085008; x=1829621008;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=vbtjI+2L2lTBiW/cPdkal+PoQa8biMxNHbusrFLHx0Q=;
 b=g6LMszP/9btdu1x0UhRMPIA2iLt2tekcvbI0r9vRJ9yrKomn4jJgXwu4
 LlQ7LS6j75yWvpdUbl6ZSWtenY36xGHo9VE8rUFd5ejTj9BUbVhKvxOdN
 OF0dMYuaGfWFT55BZV85dW/+tpRdOvENYPDFhD7dqSobzVksy0JoplSvG
 A6KV3/wu1qAfJameBdPkUJXKzxa80nm5NCO8gfJpgo3M92IqIIjY3SJOY
 jji6UEjCsBphH7GpCT6qR5QLMxGy88hvbpicO2HOPaJRSmtn40WvUoReG
 RqC6/MSrwRr8OOVRTbI1VGtlWWn43YPVdbQni/WNKheN8eNcGTs+1FU0F w==;
X-CSE-ConnectionGUID: zFavo9pLQVS2vyQ8cQJxzg==
X-CSE-MsgGUID: LgcyvE6lQau2gDhySetJEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1098828"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1098828"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:03:27 -0800
X-CSE-ConnectionGUID: 2dZB1DDYRJGDBNXscHUzXg==
X-CSE-MsgGUID: j8F+GQRBSdaI0t4NxEh2/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="20129330"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 20:03:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:03:26 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 20:03:26 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.56) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 20:03:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xVCKYeFNlkSV0gMlOuC3tV7/lsqdjULHbSWrUaWuF3IiSKYoFFsbu8kvv6++c01YW7ThVuWlDW8BN1mKpx8Uamzmtef8wTmqrIFI54Vy4Jlgfb4WYR/yO8wJhvyaAmlVswiEjADOpM7dM8DYlZMfagPUMoBy9fju5gmUDQf0Q5sQSniaAePUVEOUmKy5y2EIL8q1qYWEkz0V3wxcCjv4M8X5VGqbsV/iv3eLEff5sWqFbnDSk3QKZVame4ucgiGtXMEKfW93lH4heEruIdhlXmLNLLj2ckY8ElY7lYVL6mPFGq2U43WdmJOeMs6lSwKxj8k7fujm5NykohrN5y8mZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbtjI+2L2lTBiW/cPdkal+PoQa8biMxNHbusrFLHx0Q=;
 b=b5rshkrJKEimSw4vhlLZ/HoikxmtILS2SrSPswBBaR2OOVvGvHLlTRqXCa0Rk4mnJjhYMAivydVDboeLONM0OPuvl90Ucs3p5uwkRO/Ms0uAkYyeyHT8bBtQpPGuYA6eOKp9AspDYzWqzJsOwI8mpyr37B0JY1y6PFY9NqXCfAfSgFihUCva57jYZxV/OVkIkTjLwAua9Yl19zyUNUJRXEZT9VaEc3CvKTHJBwjRDL9YRJQ+DzBqq9GPNzJ128p6JNxMQjd6G8SVDIUT8pnTiZOFdfSFZYwHTkaAyN3a753x/wqsoQZMTOirzsOuzt7X02noNyOVxtWp38YICWYjQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH8PR11MB9772.namprd11.prod.outlook.com (2603:10b6:510:3a4::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 04:03:24 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 04:03:23 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 06/13] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
Thread-Topic: [PATCH v7 06/13] drm/i915/dp: Compute the DP symbol based timing
 generator parameters
Thread-Index: AQHdiH6LpITFAU1TYk+NucrmnTOex7dV87KAgBWxDOA=
Date: Thu, 24 Dec 2026 04:03:23 +0000
Message-ID: <SJ0PR11MB50397A45E7FB3BC8C32B8FE5BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-6-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260553@kernel.org>
In-Reply-To: <sashiko-outbox-260553@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH8PR11MB9772:EE_
x-ms-office365-filtering-correlation-id: 0d2636e2-f32a-4e76-19ba-08df6172db12
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|3023799007|22082099003|18002099003|38070700021|261021121427099003|261009223027099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: gM4uXg3vwQLtMN2bAleaXkYInbR4C5aJO8/I1mB2FLUWG0yJ0K3vLGIbfrz1SERcExf6QJQWkH1F43U5jowcALMeKKW3Nb5TW12N/iDM3A+GCh1R4xu61/4pv2aH4hBzy1Y/BVKxc82Gx/3MSEUCBXIPwU4ZcYdZblZnzAx1XsnjpodGPaSaThq8/FtyguCoR4Z3BlgZT+/9mFxEii8t6bg7kfEGIXT4OgA08lu/FHHIUFh6lFasz+8qIpccK5kwht7RwZJ6KxsXKDLV1NMlj939lBYc++fBG1cHkc5NXH6tzE/R+ABn6sw7thp2Q1h+F/w4/cke0nNPuXExS38BvQ4sOAFD066tsi0l8lmLYgFCA85oZ2LxWQd04OnYoEtqnX/rwHhpJd7Qrl2BlnMwMsTT1iMW4Fbnz8kQBJaN0dJJafbC9aiB/yooEPXWD3vIALELu0o9ObREswaW1kk3SuqdxeVM3rD4zGV146Z264NzTQquijFz4Nak940oLaCCz9KKVL+weo0P2eYwzMxYRRbfoJfelOf6CvNi4zxWjmvXvK072nKgvQWuuBRiHiKhFKub3If4IYs+92Yhth1wdFotupposCMyONemjrqoYW7xFx9Y1A0C/9eu0J2zzbpq5O8dSDWgpesCIZuthem+naBcjsGlt/5zzT2RQ9XLLEQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(38070700021)(261021121427099003)(261009223027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RythbmdOcnhFVTF3bit1dWM4eVVIN05Udm5tNHgzRDVzaGQ4OTdkRnUva3pJ?=
 =?utf-8?B?OGdSU0Y4UEQyNU1wRHNRUGJDcnoyZUJOakt6WVlZUFcyUlVDZFl5cUI3Mytx?=
 =?utf-8?B?U1NOTGRXaFVkM252RFJSTnY4MkVybXRsYnl3amxnTmtKT0ZzMTNlTFVvNjFu?=
 =?utf-8?B?dnA5ekZNdTVuRXY5SUFzU0tZaHRkOE5MelFxSHIyUlkyZVNvV1I3ZnROU25h?=
 =?utf-8?B?N3NqZUEwbFBlQVlrR1lYMlVqcDZYZFRVZzVDRUdvYjU5Qk9DQ0xMdDVYTzJN?=
 =?utf-8?B?UjVkRnFZMDd0MlJhZWJWT3RGMzFNMTFlSVNDTUpPZXB0OXVyZ2dPcERCWU9v?=
 =?utf-8?B?WnUvRWY3czJPVHhHWk16ZmIwNHVvdEI1NVdFcGVlUFFhQjdVTDZSMGlmcWcy?=
 =?utf-8?B?Ym8rYVRkNjVYUllFS3ZZVjFjd1dsZWZlNEhnRlRsOG44RzAxV21CaVkvU2Vs?=
 =?utf-8?B?WXRwMXR2dHlzcVFlNnZnSkg0bVdvUVpvTXc2YjJRaytNREZaV3dINmN6eVRo?=
 =?utf-8?B?QlFjT3NsWW5lczJVL1M3VHFvck1SdzlVbTJvdCtiZmdES1pxTHZXQlpBbmZM?=
 =?utf-8?B?ZUIzYU0reWNVd3c3TmVqMXNES0svTnF0Vmo2b1hQanAwbFg3dTZwWDNJaHo1?=
 =?utf-8?B?YURJczcwdUlITmhnOGUxTk85VkI4V0VpRU5qWVlNOXhYTFB6b1ZNZWNCREpC?=
 =?utf-8?B?MENueFhnOHJsdmxIVnBmNXMyS3ZJN0FKK3Q5SDdtZFRpd2Y0OG1pbkJDakVk?=
 =?utf-8?B?M0FpVHdNUFJSTkVEVEZRRUhQcTg4L3NLTDl4MmZxNHgyWWpHYW51a0MrUVpq?=
 =?utf-8?B?Qi9KR1Zoc0syVm4wSGwwR0k1R3NzUi9NSGovREhYTFoydkNYRXZ6OXhkem51?=
 =?utf-8?B?WWZvcUNUdVlCR1RHTExqb1A5MHk5MUgyblV3UkZ4TS9nRittSW9SVWxaS3hD?=
 =?utf-8?B?dGdDT1U4NkdDMXRBZ2lzN1EwMVBmTEpsaitrMXRUK2d4TUZTc1d0VXZKdmEy?=
 =?utf-8?B?QjEvSUxIRTgxMVVtNC9KdkROVldYUDcyekJGMERma0l0NVdmaE11cXpxTkp6?=
 =?utf-8?B?NVJ0b1plZVRNUVBPWGJqL0Q0VUpMaHdwbzNueVpYbnM1Z0d6STU3d1JaUDNv?=
 =?utf-8?B?aXZpRUhqOWQzamhVUjVkblBkbS9KamEydEU2d3BXK25uTVBEb21RbUp0Znp2?=
 =?utf-8?B?RmdaNlFtN1lpTk5jVTJIMThqV0laaEp3TkVZa3huTEVPV0hDaXVkYXVlU2F2?=
 =?utf-8?B?cFU0VndycS9HOEZ4TEVTaFh5SDY1NXlBeGtwY1NlRFFUMHRKOXFydThiOVAx?=
 =?utf-8?B?U1dGUEU1WlNFSXdLeTVCRzE3UU5kNEtTeTZnUkV6bDdRdWgweHNRcC9ITG9G?=
 =?utf-8?B?aHhYMWltSFUyWVRvSlZXQXI4Vi8vM2Q3djEwR0JURzVKeml1M09WeFZmUVVy?=
 =?utf-8?B?LzBQOS9ZbVNiZzNBdWJ1WUg0K2ZHQmE3NkFTby9ENE5Fenl6REp5VTYxUHRt?=
 =?utf-8?B?UHB6UmQyMEtYbnhlUzVlL0ZrZUZlY203dk1aaHJFbjhrTlpNMU5hR1p2U2M2?=
 =?utf-8?B?TlV1aTMyOFhXV1RKT2tXdHZGT2lmaGd1ckZ0NUF1RlFEMGFCdDNVc0Y0RFYv?=
 =?utf-8?B?Z1hsWkwyU1poSFFEN2ptSVRuNkF5MExBVzhka2RsRS9yanFuT3QxQzQ0aFgv?=
 =?utf-8?B?VjBzZGlkcDhQVjhjL3liRU1MQkU1YlZXRS8ydm4yVmk2Y2VTbTBYREpCditn?=
 =?utf-8?B?em1xaHMvaE12eEplN2tKTmdsRFlvaUQ3WFpQcDFxdlhIMS9DVExTRnNvZ29n?=
 =?utf-8?B?a285REFLUjRjY28vdUlhSWtwY2pJbnlETFYvL2R1UGVHRXRyUFBvWnJLZ3di?=
 =?utf-8?B?ZFArVGxycVZwcUtSd1pqZmU3SEZoMS9CRWlxTEJ4ZzZROVFTREdYczZxcG1s?=
 =?utf-8?B?Nis4dlVkdmxDTk5LRGtSUkFDSE9KTkNzZU5kY1ZCeU9XbGFkS2NyakdvaU5z?=
 =?utf-8?B?VHhiZVpFYkN0S0RXV1RNUmhDL0dJVmJJY2xQMHFiZWtyeVFFczZLMjBieHdk?=
 =?utf-8?B?YjhnZ0w3d2ZVT01YZGhrZkViY2dBY0JtdHArU2hySEVRemlqYzRwRXdCbkpt?=
 =?utf-8?B?eG5oZXJyTHNNYW1QWGt2UmtIK0hmV0JKUkxMT1BlRGJJdG5qVVd6ZjR6YWo1?=
 =?utf-8?B?VWc3NkprYThsRVIxVzJWamtOanVOcnNCa0xtR0hnaHBtanVveEtEOWF3blNp?=
 =?utf-8?B?dHhLN0VORmV1WkJhalJmVjF5cDlhOWNkRlZZSmxPei9xeVBsTG9adkhSNTV6?=
 =?utf-8?B?bFMrVVlmSkRJay9MVklxKzBWMEh4YXM5WU1CeWF0dmdWeXlJRkhZQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iBvOcFYXQ1JSWriLj0jdjXOGIbsebXntcsCoEfSWGRF+li43VHy5eSajeaNBrnUo3GQrhh4xPb4uGM+i72Dv6q0PLkbmUthek/S4PGOYpo46LEY+v1oy43F4+E7AOFZBVmikrVV/uixclwQWY1DPiecTW9oCvnwlIgiwz/+cCVzAHbWqtoTPop70noGgIHc6g2dzdUjzXyQM+EdTGakMJskbk2YuUKwDH+tqFmk51gJ7EoLWUqWo23aoTHIb4FOXbSbKfG3GoikMV4TMPtiO/Tc5YHxI7R8xYcy5wE2I/H3eQbdho4KE1ppb+lXMprrPBdmywNOywqHCB5EeKzmMzg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d2636e2-f32a-4e76-19ba-08df6172db12
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 04:03:23.9164 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OhjT56z/IGQsuaTInzt+ESAKXyQsFAx1YFNL7BtzvThQFhVkR/SnF18r0xIRSkZoI8aeX77LM180KWCaTeSRog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9772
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MTAsIDIwMjYgMjoxMiBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjcgMDYvMTNdIGRybS9pOTE1L2RwOiBDb21wdXRlIHRoZSBEUCBz
eW1ib2wgYmFzZWQNCj4gdGltaW5nIGdlbmVyYXRvciBwYXJhbWV0ZXJzDQo+IA0KPiBUaGFuayB5
b3UgZm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVu
dGlhbCBpc3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IDEy
OGIvMTMyYiBTU1Qgb21pdHMgU1NDIG92ZXJoZWFkIGVuZm9yY2VkIGJ5DQo+ICAgc3ltYm9sIFRH
DQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGludGVsX2RwX3JlYWRfcnhfbWluX2hibGFuaygpIGln
bm9yZXMgRFBDRCByZWFkDQo+ICAgZXJyb3IgcmV0dXJucw0KPiAtLQ0KPiANCj4gY29tbWl0IDZh
ODUxNzAxNWY0NGQ0N2E1MjkwZTA2NDNkMGZmNDlkMTBlYjMwMDgNCj4gQXV0aG9yOiBBcnVuIFIg
TXVydGh5IDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4NCj4gDQo+IGRybS9pOTE1L2RwOiBDb21w
dXRlIHRoZSBEUCBzeW1ib2wgYmFzZWQgdGltaW5nIGdlbmVyYXRvciBwYXJhbWV0ZXJzDQo+IA0K
PiBUaGlzIGNvbW1pdCBjb21wdXRlcyB0aGUgRFAgbGluayBsYXllciBzeW1ib2wgYmFzZWQgdGlt
aW5nIGdlbmVyYXRvciB0aW1pbmdzDQo+IGFuZCAxMjgtYml0IERhdGEgTS9OIHZhbHVlcyBmb3Ig
OGIvMTBiIE1TVCBhbmQgMTI4Yi8xMzJiIFNTVC9NU1QsIHJlYWRzDQo+IHRoZSBzaW5rJ3MgUngg
bWluaW11bSBIYmxhbmsgRFBDRCByZWdpc3RlcnMsIGFuZCBza2lwcyB0aGUgTWluIEhibGFuaw0K
PiBjb21wdXRhdGlvbiB3aGVuIHRoZSBzeW1ib2wgdGltaW5nIGdlbmVyYXRvciBpcyBlbmFibGVk
Lg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRl
bF9kcC5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4g
PiBpbmRleCBkNDQxZjFkMmQyOWUzLi44MzU0MWIzZDU2MGQzIDEwMDY0NA0KPiA+IC0tLSBhL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiAr
CXNzY19kZW4gPSAxMDAwMDA7DQo+ID4gKwlzc2NfYWxsb3dlZCA9IGludGVsX3BhbmVsX3VzZV9z
c2MoZGlzcGxheSkgJiYNCj4gPiArCQkgICAgICBpbnRlbF9kcC0+ZHBjZFtEUF9NQVhfRE9XTlNQ
UkVBRF0gJg0KPiBEUF9NQVhfRE9XTlNQUkVBRF8wXzU7DQo+ID4gKw0KPiA+ICsJLyogVGhlIGxp
bmsgcmF0ZSBpbiBNYnBzLCBwb3J0X2Nsb2NrIGlzIGluIDEwIGticHMgdW5pdHMgKi8NCj4gPiAr
CWxpbmtfcmF0ZV9tYnBzID0gY3J0Y19zdGF0ZS0+cG9ydF9jbG9jayAvIDEwMDsNCj4gPiArDQo+
ID4gKwlyYXRlX2djZCA9IGdjZChhZGp1c3RlZF9tb2RlLT5jcnRjX2Nsb2NrLCBsaW5rX3JhdGVf
bWJwcyk7DQo+ID4gKw0KPiA+ICsJZm9yIChzc2MgPSAwOyBzc2MgPCAyOyBzc2MrKykgew0KPiA+
ICsJCXNwcmVhZF94MTAwMCA9IHNzYyAmJiBzc2NfYWxsb3dlZCA/IDUwMCA6IDA7DQo+ID4gKwkJ
c3NjX251bSA9IHNzY19kZW4gLSBESVZfUk9VTkRfQ0xPU0VTVChzc2NfZGVuICoNCj4gc3ByZWFk
X3gxMDAwLCAyMDAgKiAxMDAwKTsNCj4gPiArCQlzc2NfZ2NkID0gZ2NkKHNzY19udW0sIHNzY19k
ZW4pOw0KPiA+ICsNCj4gPiArCQlpbnRlbF9kcF9tdWxfdTY0X3U2NCgodTY0KShhZGp1c3RlZF9t
b2RlLT5jcnRjX2Nsb2NrIC8NCj4gcmF0ZV9nY2QpICoNCj4gPiArCQkJCSAgICAgTExfU1lNQk9M
U19QRVJfQ1lDTEUgKiBzeW1ib2xfc2l6ZSAqDQo+IGNoX2RlbiwNCj4gPiArCQkJCSAgICAgKHU2
NCkoaGFjdGl2ZV9jeWNsZXMgKyBoYmxhbmtfY3ljbGVzKSAqDQo+IChzc2NfZGVuIC8gc3NjX2dj
ZCksDQo+ID4gKwkJCQkgICAgIGRhdGFfbVtzc2NdKTsNCj4gPiArCQlpbnRlbF9kcF9tdWxfdTY0
X3U2NCgodTY0KShsaW5rX3JhdGVfbWJwcyAvIHJhdGVfZ2NkKSAqDQo+IGNydGNfc3RhdGUtPmxh
bmVfY291bnQgKg0KPiA+ICsJCQkJICAgICBhZGp1c3RlZF9tb2RlLT5jcnRjX2h0b3RhbCAqIDEw
MDAsDQo+ID4gKwkJCQkgICAgICh1NjQpY2hfbnVtICogKHNzY19udW0gLyBzc2NfZ2NkKSwNCj4g
PiArCQkJCSAgICAgZGF0YV9uW3NzY10pOw0KPiA+ICsNCj4gPiArCQlpZiAoaW50ZWxfZHBfY21w
X3UxMjgoZGF0YV9tW3NzY10sIGRhdGFfbltzc2NdKSA+IDApIHsNCj4gPiArCQkJZHJtX2RiZ19r
bXMoZGlzcGxheS0+ZHJtLA0KPiA+ICsJCQkJICAgICJMTCBzeW1ib2wgZGF0YSBNL04gcmF0aW8g
ZXhjZWVkcyAxLjAgKFNTQw0KPiAlcyksIHVzaW5nIHBpeGVsIFRHXG4iLA0KPiA+ICsJCQkJICAg
IHN0cl9lbmFibGVkX2Rpc2FibGVkKHNzYykpOw0KPiA+ICsJCQlyZXR1cm4gMDsNCj4gPiArCQl9
DQo+ID4gKwl9DQo+IA0KPiBbU2V2ZXJpdHk6IE1lZGl1bV0NCj4gQXMgcmVwb3J0ZWQgYnkgQm9y
YWgsIENoYWl0YW55YSBLdW1hciBvbiB2NCBbMV0sIGNhbiAxMjhiLzEzMmIgU1NUIG1vZGVzDQo+
IHdpdGggU1NDIGVuYWJsZWQgcGFzcyBsaW5rIGNvbmZpZyBhbmQgVFUgc2l6aW5nLCB0aGVuIGZh
aWwgdGhpcyBEYXRhIE0vTiBjaGVjaz8NCj4gDQpPaw0KDQo+IGludGVsX2RwX2NvbXB1dGVfc3lt
Ym9sX3RnKCkgZW5mb3JjZXMgZGF0YV9tWzFdIDw9IGRhdGFfblsxXSB3aXRoIHRoZQ0KPiAwLjI1
JSBTU0MgcmVkdWN0aW9uIHdoZW4gc3NjX2FsbG93ZWQgaXMgdHJ1ZSwgd2hlcmVhcyBmb3IgMTI4
Yi8xMzJiIFNTVA0KPiBpbnRlbF9kcF9jb21wdXRlX2xpbmtfY29uZmlnX3dpZGUoKSBwYXNzZXMg
Yndfb3ZlcmhlYWRfZmxhZ3MgPSAwIGFuZA0KPiBpbnRlbF9kcF9tdHBfdHVfY29tcHV0ZV9jb25m
aWcoKSBjb21wdXRlcyBsb2NhbF9id19vdmVyaGVhZCB3aXRoIHNzYyA9DQo+IGZhbHNlIHdoaWxl
IHNraXBwaW5nIHRoZSByZW1vdGVfYndfb3ZlcmhlYWQgYmxvY2suICBFdmVuIGFmdGVyIGNvbW1p
dA0KPiAiZHJtL2k5MTUvZHA6IEFjY291bnQgZm9yIHRoZSBzeW1ib2wgVEcgaW4gdGhlIERQIEJX
IGNhbGN1bGF0aW9ucyIsDQo+IERSTV9EUF9CV19PVkVSSEVBRF9TU0NfUkVGX0NMSyBpcyBvbmx5
IGFwcGxpZWQgZm9yIE1TVC4NCj4gDQo+IEFzIGEgcmVzdWx0LCBVSEJSIFNTVCBtb2RlcyBiZXR3
ZWVuIHJvdWdobHkgOTkuNzUlIGFuZCAxMDAlIG9mIG5vbWluYWwNCj4gbGluayBiYW5kd2lkdGgg
cGFzcyBtb2RlIHZhbGlkYXRpb24gYW5kIGxpbmsgY29uZmlnIHNlYXJjaCwgdGhlbiBmYWlsIGhl
cmUgKGFuZA0KPiBoaXQgZHJtX1dBUk4oKSBwbHVzIC1FSU5WQUwgb25jZSBjb21taXQgImRybS9p
OTE1L2RwOiBFbmFibGUgdGhlIERQDQo+IHN5bWJvbCBURyIgZW5hYmxlcyBpdCkgaW5zdGVhZCBv
ZiBzZWxlY3RpbmcgYSBsb3dlciBicHAsIERTQywgb3IgYSBoaWdoZXIgbGluaw0KPiByYXRlLiAg
VUhCUiBTU1QgbW9kZXMgbmVhciBhIDEvNjQgVFUgYm91bmRhcnkgY2FuIGFsc28gZW5kIHVwIHdp
dGgNCj4gY3J0Y19zdGF0ZS0+ZHBfbV9uLnR1IHVuZGVyc2l6ZWQgYnkgb25lIHNsb3QgcmVsYXRp
dmUgdG8gdGhlIFNTQy1lbmFibGVkIERhdGENCj4gTS9OIHJhdGlvLg0KPiANCkFkZGVkIG5ldyBm
dW5jdGlvbiBpbnRlbF9kcF9zeW1ib2xfdGdfc3NjX2FsbG93ZWQoKSB0byBoYW5kbGUgdGhpcy4N
Cg0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC00NzM1LDYgKzQ5NDUsMTggQEAgc3RhdGljIHU4DQo+
IGludGVsX2RwX3JlYWRfZHByeF9mZWF0dXJlX2VudW0oc3RydWN0IGludGVsX2RwICppbnRlbF9k
cCkNCj4gPiAgCXJldHVybiBkcHJ4Ow0KPiA+ICB9DQo+ID4NCj4gPiArc3RhdGljIHZvaWQgaW50
ZWxfZHBfcmVhZF9yeF9taW5faGJsYW5rKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApIHsNCj4g
PiArCS8qIDhiLzEwYiwgMTI4Yi8xMzJiICovDQo+ID4gKwlpbnRlbF9kcC0+cnhfbWluX2hibGFu
a1swXSA9IDA7DQo+ID4gKwlpbnRlbF9kcC0+cnhfbWluX2hibGFua1sxXSA9IDA7DQo+ID4gKw0K
PiA+ICsJZHJtX2RwX2RwY2RfcmVhZF9ieXRlKCZpbnRlbF9kcC0+YXV4LA0KPiBEUF9SWF9NSU5f
SEJMQU5LXzhCMTBCLA0KPiA+ICsJCQkgICAgICAmaW50ZWxfZHAtPnJ4X21pbl9oYmxhbmtbMF0p
Ow0KPiA+ICsJZHJtX2RwX2RwY2RfcmVhZF9ieXRlKCZpbnRlbF9kcC0+YXV4LA0KPiBEUF9SWF9N
SU5fSEJMQU5LXzEyOEIxMzJCLA0KPiA+ICsJCQkgICAgICAmaW50ZWxfZHAtPnJ4X21pbl9oYmxh
bmtbMV0pOyB9DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4gQ2FuIGlnbm9yaW5nIHRoZSBkcm1f
ZHBfZHBjZF9yZWFkX2J5dGUoKSByZXR1cm4gdmFsdWUgbGVhdmUgYW4gdW52YWxpZGF0ZWQNCj4g
Ynl0ZSBpbiBpbnRlbF9kcC0+cnhfbWluX2hibGFua1tdPw0KPiANClRoaXMgaXMgdGhlIHNhbWUg
ZWxzZXdoZXJlLCBidXQgd2lsbCBhZGRyZXNzIGl0IG92ZXIgaGVyZSBhbmQgdGFrZSB1cCB0aGUg
cmVtYWluaW5nIGRwY2QgcmVhZHMgYXMgYSBmb2xsb3ctdXAuDQoNClRoYW5rcyBhbmQgUmVnYXJk
cywNCkFydW4gUiBNdXJ0aHkNCi0tLS0tLS0tLS0tLS0tLS0tLS0tDQoNCj4gaW50ZWxfZHBfYXV4
X3RyYW5zZmVyKCkgY29waWVzIHJ4YnVmICsgMSBpbnRvIG1zZy0+YnVmZmVyIHdoZW5ldmVyDQo+
IGludGVsX2RwX2F1eF94ZmVyKCkgcmV0dXJucyBtb3JlIHRoYW4gb25lIGJ5dGUsIGJlZm9yZQ0K
PiBkcm1fZHBfZHBjZF9hY2Nlc3MoKSBjaGVja3MgbXNnLnJlcGx5IGFuZCByZXR1cm5zIC1FSU8g
d2l0aG91dCBjbGVhcmluZyB0aGUNCj4gYnVmZmVyLiAgT24gYSBub24tQUNLIHJlcGx5IHRoYXQg
Y2FycmllcyBhIHBheWxvYWQgYnl0ZSB3aXRoDQo+IERQX1JYX01JTl9IQkxBTktfRU5BQkxFIHNl
dCwgaW50ZWxfZHBfY29tcHV0ZV9zeW1ib2xfdGcoKSB3b3VsZA0KPiBpbmZsYXRlIGhibGFua19j
eWNsZXMgYnkgdXAgdG8gMTUgTEwgc3ltYm9sIGN5Y2xlcyBhbmQgY291bGQgcHJ1bmUgdmFsaWQg
bW9kZXMNCj4gb3IgcHJvZ3JhbSB3cm9uZyBoYmxhbmsgdGltaW5nLg0KPiANCj4gUmVhZGluZyBp
bnRvIGEgbG9jYWwgdGVtcG9yYXJ5IGFuZCBzdG9yaW5nIHRoZSB2YWx1ZSBvbmx5IHdoZW4NCj4g
ZHJtX2RwX2RwY2RfcmVhZF9ieXRlKCkgcmV0dXJucyAwIGF2b2lkcyBrZWVwaW5nIHVudmFsaWRh
dGVkIGRhdGEuDQo+IA0KPiBbMV0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci9jMzllOTliZS1k
OTIzLTQ2NDgtOWZjYy0NCj4gYjdkNjQ0MjFhMjUwQGludGVsLmNvbQ0KPiANCj4gLS0NCj4gU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEw
LXZsay02NDAzNi1kcC0NCj4gc3ltYm9sLXRnLXY3LTAtMzU2NWY1YWQ5YmYzQGludGVsLmNvbT9w
YXJ0PTYNCg==
