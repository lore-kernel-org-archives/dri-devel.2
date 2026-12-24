Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B7D606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 03:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WGmRECsV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9E3F10E274;
	Thu, 24 Dec 2026 03:40:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06E9C10E0C7;
 Thu, 24 Dec 2026 03:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798083638; x=1829619638;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=mMRv8F9yw96JoBALoeg6TkL9TlKFCunv58jBXSKI/Oo=;
 b=WGmRECsVpjljhpAQmWBkD0xwePbwyD4Cb1rYfD/sALOxdtzPxIQBKM9M
 7zUX1sPSLPoaXbZ16/ESTKjDU81hU1Zk5nL+Zq9sU60xl7O3gWhXLNr7r
 V40pqx8qdPn3flUZJiMbk5JqlA9cX/GlZWk2f/qJOtCG6ao2oD298ZfjF
 QSr2s8c0BiGhuTa0Mf8PvOvOMwKR5OvDNsRJ5UnA2aWSm6QzmdC0p5SdD
 sTwbxKH/iw+vEStk+UNbzAAisP0PGeKjO9+LKtRzAyAQh/GOz8BxbekwD
 A54TspiiynZcrtGb9TFQACwoNHCKLZiP49TRsGbFdM5sfJnstHRN67eag w==;
X-CSE-ConnectionGUID: Ynf3XkGxTvyRCSViiQN+RA==
X-CSE-MsgGUID: IjTA2505RIGxQEsc8lZctQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7201075"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7201075"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:40:38 -0800
X-CSE-ConnectionGUID: zmjH9PpQSSmF47znTW8opA==
X-CSE-MsgGUID: gi1IbpVWQFqQrFshZKu/vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="17214958"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 19:40:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:40:37 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 19:40:37 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.61)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 19:40:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pRzZ2/SQhTDeaot7XAqsvCtNpNyG7dO7PGI8YUohbXbOBi9DqqveeU5zFfDR4zZHjXWfWX8po3MYHy1A3zxpEE4zSubI2hmhtikrgaKqI4Ty2yV3foT4qFK1erjkkKzoZlE6uPBMhRtI+1w14vz/0z+EgRyX34vSVk194j1d9kSZA66Fq1CZcDgzQ+e6131Ru5MPRJsmTsO2Lc6Tm5gx1NUc3ZwFTA2ecJ/jWlmtv4SafPLSbvxq2+Oxj8RmyV04B1erNega9vDh7jNbVtCUO2QpcKeW5rsdFoM0DpIuA7t9OolVehc9OcnWNk/NCTkdgzXWYeZXBmnnq++r52XsdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mMRv8F9yw96JoBALoeg6TkL9TlKFCunv58jBXSKI/Oo=;
 b=hUShmu3kXyGUJt0uOUVsnqNBuptw63YRCdFdlVz2aSquJ2vrrbb/4lDJKiaNvWXViVaGLv5z2Bwvz+W28PCrtfuOqtCnF9gGmZBirYY5R+rokmkzTcB5t3SFuiKni19ZjEf2mccDwOWZQGK02Bu1zBYFCMocEunM9oqUdCFF561zeKW5zlE8JVWcLmqUxo7MRcLg8+BiXBwzRQIOK0qDagBSCLKa3IyBbOKimBmmYJHCr0ZIa4qoXrG0/0CCb8kSP4XwRt4U4HNAWeJf8wFPaBQLILaynWAyPZv6DWa3BHrr69rvmhNiQpqxG7xjk5Y4QToNSArB9OOW+8X6X5xLRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DM4PR11MB7352.namprd11.prod.outlook.com (2603:10b6:8:103::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 03:40:29 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 03:40:29 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v7 01/13] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Topic: [PATCH v7 01/13] drm/i915/dp: Factor out the DSC slice count and
 link bpp lookup
Thread-Index: AQHdiH56u/6iMM7UIUaIYAXzDhUDXLdV8B0AgBWu12A=
Date: Thu, 24 Dec 2026 03:40:29 +0000
Message-ID: <SJ0PR11MB50394F7D5AF279029B6A0EE8BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261210-vlk-64036-dp-symbol-tg-v7-0-3565f5ad9bf3@intel.com>
 <20261210-vlk-64036-dp-symbol-tg-v7-1-3565f5ad9bf3@intel.com>
 <sashiko-outbox-260531@kernel.org>
In-Reply-To: <sashiko-outbox-260531@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DM4PR11MB7352:EE_
x-ms-office365-filtering-correlation-id: df990b33-c46b-42bf-3714-08df616fa7ce
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|4143699003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info: rEhOQG6DP7jsxQj4Iu2Z5daKdf33OeuV3eoAtELE/nMtTDlGIy7dlB2krf3xC7nH2XaFXT7u1GYQXG/iWTx5DVD0UXgLdo/3GPWcFUzus5gdUKMoyJfNGQ7zLff0x9tXdUgEgJkkuLcVt3gpqKYmh+Th+fkOkof7Txcu9U4ylO4mGfJQHxOBM2o6sG/huLNTCftoRpjQqvrmkbOoyVc/Mv3yOYKmqTPkcavJHOFdh+BQZTy4T05YWsZ1nq+XU/CdGCTPWTIrAghyT+vwyFQq36/6HDxtqGsrx84bw+VtsgAByQrs1WhepDH5k8oLFar1/7nm3H6/W6gPtKszVLIcQ+2S2EXfUriTcAqM9WrnX3ZxpCoVzRubnuZxVp3zHAjOQLiEiER21JaLtpd5zjvd7hA1gXCFt7868PCp01AgrdUPD58edXpLSgGPKlEYVuX5c5dhVlqUgCNoyl9zNgR5tsItpC5ufErXB9tkDZdTM7/PLx14qX1vAZxljpmmeJsSk7n5ywhAkd/rI9QGak4u3+oO58/XVv0R8R6Q/H8gI1wbT8Z6WAB6vpY8BgZ7dEXaT6274Y1f10umW79ryhexiAS2+PM/UxGqENAaoVH0f4S6U1U2Ugxuw80wt7n8DTKIAP6RRz7bvrMzbyLNRdH1N6dhb7S257wzNVDC4iikPog=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dHpWa1JLdFp3UXhrR0ViVVBsY0t6NDFENzFkQ0dGRW92VEJ5TTdEMHQ2WG51?=
 =?utf-8?B?YnczSUFVTGRtSmNuU210SG9BenVoKzA2blJrSkJpdE5tNGxTb3ZHSW5uSTM0?=
 =?utf-8?B?aG9XU2psdHRhQjNKZmt3WFJzdU8yVVhBUkZ0R2Q1MDhwdVJxM3IwVENwSTBs?=
 =?utf-8?B?MDZyYXdYSUhrZmx5cHVlZmEzSDdrTVhxa2x1ODBZN01zLysvTGllMFB5akxn?=
 =?utf-8?B?eU5TZENKbTFoZ09RZE8rWWFpSHcvbHhLNXRjZmtvNFVNWFdpWUZXNkRYclJI?=
 =?utf-8?B?enpWQ1RWZWM4cDJyb1NtejAxcTltRTRhbnlMVElsZDJiWkJyU3FnVUFPREVP?=
 =?utf-8?B?QzJRZUcvTVpWS2xVbHRRb1RGRC9SZEhkMDRuMFFaOWFITE5ISE43d1FBaWQ3?=
 =?utf-8?B?NVZyMU5OcnBudnFJcWxHREtIdVhDcUozem95dk9xTFZuYWhEQU5BQ2FTWXQ4?=
 =?utf-8?B?RmZEaU95cG1pYzNQOXVWRU9KNFJWZW9ub29iQ1RuL0JRN3ZMQXlYUDRJaGhZ?=
 =?utf-8?B?Y1FlRVRwK1FjakRBR21GZTR3Y3dBSGVHVmcvOGtZbmtyRXM2YXg2Qk0vSTFS?=
 =?utf-8?B?amZRaE42eXN0QVdOVURDTGpsMUoycEpTdHU0R2lNaFZ0MTFqTnVUNVNmaDM2?=
 =?utf-8?B?V2xRMmNtU1ZhbURVSHdJR3ZJTGllcEdieHhrcStaYkRtcmRBS2RzRGpSamIv?=
 =?utf-8?B?cS9kQWszN2hGc2Z0Wjh2Ti9yRno5blh2T0o2dUthb3dSTmx4YTBmS1B4SzN5?=
 =?utf-8?B?ckEyQWhMek1OREY2Z2FpMWxEaFZtQXZxeXhHSEdZc2R1TkxsZjh4bXg4ZlBu?=
 =?utf-8?B?MGcrUDhTb3pQSW9uamZ2R0hORTZNRzBXN2MrbTRTcmVXc2lJSE55MC9DV1hT?=
 =?utf-8?B?bE5nUlF0TkEwTyt1YzdUY2o0MmZMcFZOVGxpR1gwY3BZQWFHaXR2WExFRjdI?=
 =?utf-8?B?MnpPUjN4bjVKZHc1N014NFQ2bExtbSt6TFByb0xQUXZXQ3BHbUFYSG1FU2FX?=
 =?utf-8?B?UVU0NlErMzNSQkdFaDNlTkhBbG15OU95cStQdHlQUUZ1UmdzQ0tSQ3hFZTQw?=
 =?utf-8?B?akd0bXlTRXpuREJMcWdTYUhxRjh6OUw3endORHRBZW9LNmx5Z1ExOGQ4ZHV3?=
 =?utf-8?B?bEt1YStsVytzWlB0YW5GYlp5YXBTWU9PaHpOdExwRU1Xa0tKRTZoeHl5S1h4?=
 =?utf-8?B?TXlSM0V0bGRXV2pTTyt1Yng0YVpia2VuUUNmTmJFV29tT3NOa1FwWU42RVVM?=
 =?utf-8?B?NHhOTVhZVDdYZnRuMkZicWZETUVlek9jc0lrZjdST3hJSnpzbTdPR2lYdVhG?=
 =?utf-8?B?VlYrbkhVbC9QK2ZBYVZmVXZXL0hKaWtBN2JYVnBja1hVVkwwWUpnRzFCQVg1?=
 =?utf-8?B?TmNFTmlLUVlGZVNuWWFzZHY2UVRYbkhZVDJMN1VtR25hYjNWMjZCRFBrOXhR?=
 =?utf-8?B?Uytic0dsUDNZWFZ0dU5TYWRPYjdjUTRSTkxYaGpHcWlQelBkN3NjSDJVamhH?=
 =?utf-8?B?WjlNbGJrWnpQZjhpeEphOVRWVDVodyszcFVUaVAwbmhlN2tZalV1ZS9vbFRF?=
 =?utf-8?B?Rzk3MVFDZUM0Vi9BRDJqOTkvYzN4bGgrYjdqK0V6Wk16UzQ4QmpBTkh5TFE5?=
 =?utf-8?B?MlBZZjJVVEpoN2ExbG5vZ0FuZ3cwVnh4OWhOeUVPL1k5U2tpT3ViK2VmNE5R?=
 =?utf-8?B?NWxLR0VONjVucjlSSmtiTjVhRGpzRVpiZHdCSHBTL2hBOHJlcStrdE45WGFI?=
 =?utf-8?B?eXdVMUtNK3hNaGRjZkg4bU1RbjRqMkxWQWlnZWZMZmJDS2cyVEpQdjdPdGY0?=
 =?utf-8?B?NFQxTUh2VWhHZ2VlWFdkWlcxK05pMmhIRks5d3llMXJlMXZ0OFRtV0s5c2lW?=
 =?utf-8?B?TVZZUzY4OGpZcUpJR1BuZ3F0NS9TYzBCTnpJSmFWWkVOYnE3ZHdPYXlYTHht?=
 =?utf-8?B?Z085TnZDL3ozMGp0RERsME94aklMOG44QUtVUnJUVHEvVVNsWkRXOG1oU29I?=
 =?utf-8?B?WndwelBJSXM4V0FTcTN1TFNuekEwK3JrS0hLSHNjdXdJZkc5cERTNWtKOVZG?=
 =?utf-8?B?d2g3VUVxN21GTzFNTEZIRkxsQThsYkNodkRhMnp2SzhQdUM2Ny9PQ3YwR2U4?=
 =?utf-8?B?bzcxWDZJZVdnL2p1aS8zWHJYeXRUbzAwaDdlcGhYZkVlZ0FBTHU1UFRWR24y?=
 =?utf-8?B?cm1yQ2d2WmhHcExFQUVNUC9CbFNOSFo3clBsUG1UN0I1eWxyWEhPdUUwZzBx?=
 =?utf-8?B?VU9aamtDdVRBb1l3OGkwY1FQd0FKQjJ4cFVoYXdnN0lLc01NNHpxRzdEUStm?=
 =?utf-8?B?dU5lTTQwZUplU21rNnRmVnd2czJJekVMZmV2SlRVUy93bmY3eWNRUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TDu5R9JbFCqBjq6dF/tfHDwkHq23MaKqIRtqir5TixVmw/IVEpYTevL/zFy0CwO0fxOJq/g+biUrdgVpA0UfHwcfS/vI4qR2YFhI2vhh4v7gjIAe9MvcFNYDJRY+Ed/wcG/XsOnvuU+OAPNsdHRAlX8/happFGMeHd8RRQW9isDYq9DWoowjvxaytB8gS7OSzV8BZoW6A61XuOwO7eG2E2CGn3TPhQoOsqtsABmOD1tOxS2wDNleTYqfuKp/gcuN+nUfCyaXfmtaO/zs/qOQdm+xwwawJCD+wyp0GHkcxsDfX+GYEIgDclr9cnTcrVaiasF8WeCcYObqEGYXesSoDg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df990b33-c46b-42bf-3714-08df616fa7ce
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 03:40:29.3994 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: n4mpkaBuC7FopzsbI9XCcAr8j27AEcNcdrh+DFwJn9gT8BBKjz+L+09awKpymOA323CPPNiRARuVlNCV7yp1dQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7352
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

DQo+IC0tLS0tT3JpZ2luYWwgTWVzc2FnZS0tLS0tDQo+IEZyb206IHNhc2hpa28tYm90QGtlcm5l
bC5vcmcgPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+DQo+IFNlbnQ6IFRodXJzZGF5LCBEZWNlbWJl
ciAxMCwgMjAyNiAxOjU5IFBNDQo+IFRvOiBNdXJ0aHksIEFydW4gUiA8YXJ1bi5yLm11cnRoeUBp
bnRlbC5jb20+OyBpbnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBs
aXN0cy5mcmVlZGVza3RvcC5vcmc7IGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4g
U3ViamVjdDogUmU6IFtQQVRDSCB2NyAwMS8xM10gZHJtL2k5MTUvZHA6IEZhY3RvciBvdXQgdGhl
IERTQyBzbGljZSBjb3VudCBhbmQNCj4gbGluayBicHAgbG9va3VwDQo+IA0KPiBUaGFuayB5b3Ug
Zm9yIHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAxIHBvdGVudGlh
bCBpc3N1ZSB0bw0KPiBjb25zaWRlcjoNCj4gLSBbTG93XSBkcm0vaTkxNS9kcDogaW50ZWxfZHBf
Y29tcHV0ZV9kc2Nfc2xpY2VzX2FuZF9saW5rX2JwcCgpIGlnbm9yZXMNCj4gICBzbGljZV9jb25m
aWcNCj4gLS0NCj4gDQo+IGNvbW1pdCA3MjI1Y2JjM2ZmYTA1NWQ5MTMzZjhkYThhNGJkZTQ4NDdl
M2I4M2I0DQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBpbnRlbC5jb20+
DQo+IA0KPiBkcm0vaTkxNS9kcDogRmFjdG9yIG91dCB0aGUgRFNDIHNsaWNlIGNvdW50IGFuZCBs
aW5rIGJwcCBsb29rdXANCj4gDQo+IFRoaXMgY29tbWl0IGZhY3RvcnMgb3V0IHRoZSBEU0Mgc2xp
Y2UgY291bnQgYW5kIGxpbmsgYnBwIGxvb2t1cCBmcm9tDQo+IGludGVsX2RwX2NvbXB1dGVfbWlu
X2hibGFuaygpIGludG8gYSBuZXcgaGVscGVyDQo+IGludGVsX2RwX2NvbXB1dGVfZHNjX3NsaWNl
c19hbmRfbGlua19icHAoKS4NCj4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxh
eS9pbnRlbF9kcC5jDQo+ID4gaW5kZXggYmM3ZDg2ZDgzY2M5MS4uZDQ0MWYxZDJkMjllMyAxMDA2
NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4g
PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBAQCAt
MzY4NCw2ICszNjg0LDM1IEBAIGludGVsX2RwX3F1ZXVlX21vZGVzZXRfcmV0cnlfZm9yX2xpbmso
c3RydWN0DQo+IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUsDQo+ID4gIAl9DQo+ID4gIH0NCj4g
Pg0KPiA+ICtzdGF0aWMgaW50IGludGVsX2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRfbGlua19i
cHAoY29uc3Qgc3RydWN0DQo+IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUsDQo+ID4gKwkJ
CQkJCSAgICBzdHJ1Y3QgaW50ZWxfY29ubmVjdG9yDQo+ICpjb25uZWN0b3IsDQo+ID4gKwkJCQkJ
CSAgICBpbnQgKmRzY19zbGljZXMsIGludA0KPiAqbGlua19icHBfeDE2KSB7DQo+ID4gKwlzdHJ1
Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSA9IHRvX2ludGVsX2Rpc3BsYXkoY3J0Y19zdGF0ZSk7
DQo+ID4gKwljb25zdCBzdHJ1Y3QgZHJtX2Rpc3BsYXlfbW9kZSAqYWRqdXN0ZWRfbW9kZSA9DQo+
ID4gKwkJCQkJJmNydGNfc3RhdGUtPmh3LmFkanVzdGVkX21vZGU7DQo+ID4gKw0KPiA+ICsJKmRz
Y19zbGljZXMgPSAwOw0KPiA+ICsNCj4gPiArCWlmIChjcnRjX3N0YXRlLT5kc2MuY29tcHJlc3Np
b25fZW5hYmxlKSB7DQo+ID4gKwkJKmRzY19zbGljZXMgPSBpbnRlbF9kcF9kc2NfZ2V0X3NsaWNl
X2NvdW50KGNvbm5lY3RvciwNCj4gPiArCQkJCQkJCSAgIGFkanVzdGVkX21vZGUtDQo+ID5jcnRj
X2Nsb2NrLA0KPiA+ICsJCQkJCQkJICAgYWRqdXN0ZWRfbW9kZS0NCj4gPmNydGNfaGRpc3BsYXks
DQo+ID4gKw0KPiBpbnRlbF9jcnRjX251bV9qb2luZWRfcGlwZXMoY3J0Y19zdGF0ZSkpOw0KPiA+
ICsJCWlmICghKmRzY19zbGljZXMpIHsNCj4gPiArCQkJZHJtX2RiZyhkaXNwbGF5LT5kcm0sICJm
YWlsZWQgdG8gY2FsY3VsYXRlIGRzYyBzbGljZQ0KPiBjb3VudFxuIik7DQo+ID4gKwkJCXJldHVy
biAtRUlOVkFMOw0KPiA+ICsJCX0NCj4gPiArDQo+ID4gKwkJKmxpbmtfYnBwX3gxNiA9IGNydGNf
c3RhdGUtPmRzYy5jb21wcmVzc2VkX2JwcF94MTY7DQo+ID4gKwl9IGVsc2Ugew0KPiA+ICsJCSps
aW5rX2JwcF94MTYgPQ0KPiBpbnRlbF9kcF9vdXRwdXRfZm9ybWF0X2xpbmtfYnBwX3gxNihjcnRj
X3N0YXRlLT5vdXRwdXRfZm9ybWF0LA0KPiA+ICsJCQkJCQkJCSAgICBjcnRjX3N0YXRlLQ0KPiA+
cGlwZV9icHApOw0KPiA+ICsJfQ0KPiA+ICsNCj4gPiArCXJldHVybiAwOw0KPiA+ICt9DQo+IA0K
PiBbU2V2ZXJpdHk6IExvd10NCj4gQ2FuIGludGVsX2RwX2NvbXB1dGVfZHNjX3NsaWNlc19hbmRf
bGlua19icHAoKSByZWFkDQo+IGludGVsX2RzY19saW5lX3NsaWNlX2NvdW50KCZjcnRjX3N0YXRl
LT5kc2Muc2xpY2VfY29uZmlnKSBpbnN0ZWFkIG9mDQo+IHJlY29tcHV0aW5nIHRoZSBzbGljZSBj
b3VudCB3aXRoIGludGVsX2RwX2RzY19nZXRfc2xpY2VfY291bnQoKT8NCj4gDQpXaWxsIGFkZHJl
c3MgdGhpcyENCg0KPiBjcnRjX3N0YXRlLT5kc2MuY29tcHJlc3Npb25fZW5hYmxlIGlzIG9ubHkg
c2V0IGluDQo+IGludGVsX2RwX2RzY19jb21wdXRlX2NvbmZpZygpIGltbWVkaWF0ZWx5IGFmdGVy
DQo+IGludGVsX2RwX2RzY19nZXRfc2xpY2VfY29uZmlnKCkgcG9wdWxhdGVzIGNydGNfc3RhdGUt
PmRzYy5zbGljZV9jb25maWcgd2l0aCB0aGUNCj4gc2FtZSBpbnB1dHMuDQo+IA0KV2lsbCByZS1v
cmRlciENCg0KPiBSZWFkaW5nIHNsaWNlX2NvbmZpZyBkaXJlY3RseSBkcm9wcyB0aGUgdW5yZWFj
aGFibGUgLUVJTlZBTCBlcnJvciBwYXRoIGFuZCBsZXRzDQo+IHRoaXMgaGVscGVyIHJldHVybiB2
b2lkIHdpdGhvdXQgdGFraW5nIGEgY29ubmVjdG9yIGFyZ3VtZW50LCB3aGljaCBhbHNvIGF2b2lk
cw0KPiBsb29raW5nIHVwIGNvbm5lY3RvciBmcm9tIGFuIG90aGVyd2lzZSB1bnVzZWQgY29ubl9z
dGF0ZSBpbg0KPiBpbnRlbF9kcF9jb21wdXRlX21pbl9oYmxhbmsoKSBhbmQgZnV0dXJlIGNhbGxl
cnMuDQo+IA0KRG9uZQ0KDQpUaGFua3MgYW5kIFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0t
LS0tLS0tLS0tLS0tLS0tLQ0KPiAtLQ0KPiBTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAtdmxrLTY0MDM2LWRwLQ0KPiBzeW1ib2wtdGct
djctMC0zNTY1ZjVhZDliZjNAaW50ZWwuY29tP3BhcnQ9MQ0K
