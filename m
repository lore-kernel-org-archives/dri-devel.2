Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36700606A690
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R5LHVBY/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 935DE10E621;
	Tue, 29 Dec 2026 08:54:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C481310E1E5;
 Tue, 29 Dec 2026 08:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798534462; x=1830070462;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=ByrWrpMEOriFg9HnO8kEQRt8utRNa3mQRG7BGLuJAnM=;
 b=R5LHVBY/AY0GJ5WrPhoUrgkmMaUcPcx1b31wavju2h61KSgucrNhnmtV
 ZVM9Ib/19Iz3ydSz/H2ruwiMiRwEJbxC5jpuRAYx7LMfGJ/BGxypw124e
 WHlPN9B8/VRy1Ei4VC2T1iWkBaqEkwidRwYpvoW51Uy1vBSwBHBMVv7MD
 wUahy0OtAYxdovN33fJLZrGrVD8TACjeGixndBAgNU97m3hk+hmTyyONf
 nlVV0ip3tbmjIvSguz08pLPdETXT2vtNRKU4VVFU3M7XgcEErIiMtuT9m
 3JdJdRun1o725WKG5dRn+Qyv4eawJEl19xwgi6bSOMB2nSsRSRu2ph5y9 Q==;
X-CSE-ConnectionGUID: Aj8UqvrqTBeFrsD9eXk/Xw==
X-CSE-MsgGUID: Tfqn1dP8Tv6Z8eh19726BA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7397990"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7397990"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:54:22 -0800
X-CSE-ConnectionGUID: 4XGvlPLRR7S7RMOZphMRwg==
X-CSE-MsgGUID: N+n3A/2uQNWUBrWYu0Pwhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20306775"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 00:54:22 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:54:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 00:54:21 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.39) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 00:54:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c/mwUnzFmeVzNbQC83W21F8x0MhKNxD6MT91YhOV9WdEF0XbzBs1LH7SAfA2E6RUVSO8dwLuiKoywbw8iV9jz8CpVH7d+KGP0JBS6PvUqt6YToK308ErfyptkzkI9w7sE4EXutC1terbvJJCYlqDnvDhZegwbIQBusYVSdqbShtbqFAc3MI4c9g872x6dr+RvzWCcne9iFYN5o3UHtc58a5NoB4MB+S4Bu5umRJmAUtvG3SLI8B0Sh7OUOVRymabJ0oIZZLJCGmM8qJVCCOUnG9FXaPRgMLkBjaNEvZIPKM1RhAlTuCQuOFNmWKrgs5JvZjwCQM1bQk2dVQ2Fagizg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ByrWrpMEOriFg9HnO8kEQRt8utRNa3mQRG7BGLuJAnM=;
 b=Qbtx+e5o6M5Y4slk4EO030CoKuvbBwbqq52CE3ALv0PTLIJPr53z61Ls7UwifAurNohUtShKhKvuF1UZ5AfL3Rd6St0Q6BjwrYhzDselYdDNKQ4suMwu41orieXtQGtXd75ao9OHhlmpJj+OI2lAX2SVbbypFkATwQsWBsOCJ+faUpK8uegU+H0q+Fe/NND+JsdOWXkrJgssaFshboaWuLY5g26Cv5fbZXJitggVnHSKo4hzSpBlFEuZpU2hp+j9LOz63OOPhjf2Z1qwiAtIlCoDwve43nheWqL/zXl+67kQDJ3NOl0bHc4byzPam58ARpxxcbdES98ztr5IxhX3kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB5036.namprd11.prod.outlook.com (2603:10b6:806:114::24)
 by DS0PR11MB6373.namprd11.prod.outlook.com (2603:10b6:8:cb::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 08:54:18 +0000
Received: from SA2PR11MB5036.namprd11.prod.outlook.com
 ([fe80::1597:1a41:96a5:2b93]) by SA2PR11MB5036.namprd11.prod.outlook.com
 ([fe80::1597:1a41:96a5:2b93%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 08:54:18 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 17/19] drm/i915/dp: Don't limit the Link M/N ratio with
 the symbol TG
Thread-Topic: [PATCH v8 17/19] drm/i915/dp: Don't limit the Link M/N ratio
 with the symbol TG
Thread-Index: AQHdk4WPEK6+2B1MFU26hOaTOAMbkLdr6KsAgAfTTNA=
Date: Tue, 29 Dec 2026 08:54:18 +0000
Message-ID: <SA2PR11MB503630CDDA400B41EF828904BA21A@SA2PR11MB5036.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-17-c193173c6215@intel.com>
 <sashiko-outbox-287124@kernel.org>
In-Reply-To: <sashiko-outbox-287124@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB5036:EE_|DS0PR11MB6373:EE_
x-ms-office365-filtering-correlation-id: 4884543a-9b88-4aed-b19a-08df658952dc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|260925021311599003|260925021911599003|260925022911599003|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261009223027099003|4143699003|11063799006|56012099006|3023799007;
x-microsoft-antispam-message-info: oZGVaNJ2Nzf/vVBTV+1icH20icnoy1UPdNOs5HECdZXr/jgpsJd2XETj1VMzkgescg+acrb6BBofvFjqyukYNui0GdMi5ZzJsSjwdbVyZ1h3168uYbxLdwxfVbKA6smQcSUU+ZMV74TtePIrYzPSiMWtcLsc1juJsGmSwn28vY3RNxxa5JfP6wOSmMg21y373F2QI/Ody3KCys1Xp3jeQRYe00xxlfA/+hDIrlV1EBWAfvrtA85LJGnPdGtZk8Ddh2QqE0eUxbHaxYFwwcx2xDfdicdm37jKZMahxWfAbiGlL4vnpdv0zCHA5lUdaJhECEU91OTqwhgqX2mxMm/ZyuxfPg/K90p9TJ0vevTmnJyjcwyy8hWM2Za3RtPNFYEFBolRjEoGU11n00SeEqu4PluJmA4bcnY2rOeZet3wvMkvhGmqze88RBWfRGOx0t/FshK+DleeLqqk6BumsKXivaJXiX4Y90xPKXXemznMkSjWbIp105e0Bcnbx3cNvJgzYUel3ztmZBjmdkskLL1xakAd8eyIE57+hj+PhPlUf2ZjE4lCK7969ykVxTE75mfyOeQoe7MrPMzxD1TOQW275Wb7cgHseiEJrdWa2CMEcBIG75/Tlzvglhj15a1ntr9WqFFF3lvJdwBH/jExwvJc2XR2NadVxQJQtxHOY6KWg7hn5+zjqaQ//rvthyKDGJKyQWMKhBJfc65t2yqN+PKXRd8HLhhh7MFJF6hzU+pNAtM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR11MB5036.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?N3JlVmxVTUw2TG82WmUwZGpCUWhXRUFVRGFrZDZyMmh4SlJqQjY1L0p1TDli?=
 =?utf-8?B?MjkxN0tNdmRqZzZOY0huUkhPelNnaHl6TzlncEZ2OTg5ajUyMlF4SkJISDN6?=
 =?utf-8?B?QUZUSFZ3U05tVVVRSGpGYnArZlVWYTZSN1hCOXhtTWdkbzUyOE5ENHhwbFUx?=
 =?utf-8?B?RTZ4Ump1WTgrYWI5MXdDZWpRRW5qYUs3elZvaTN0Zk53bE1BTnljcm1oZTVN?=
 =?utf-8?B?OTd6ckY2THpINTREdDdGclJ0L0pzZUdyYkNmak9ONjhBQSt1K2FIL3cySExG?=
 =?utf-8?B?cytRWjJmZDJvcmV5TlFUaEpOTE5aajREVWNYMjV6c243cTFRWlU4Nnh1cHBl?=
 =?utf-8?B?ejQvcit1SGhXSUJUZ3RrbFBuVzR4M2N0NDIrQnFtTTk4bDFiRm1FdDV0empk?=
 =?utf-8?B?VFRQdE8vc2s4RHBvMUthZ2RwQVdwSGxmcjRjRmZhNjVSTVFCNEprQlEwckFN?=
 =?utf-8?B?K2xGRkpoWUkrSk0vWlEzKzgzTzVmeUwvVEhzVmR2Smpud25CZDdrb0t3S0gx?=
 =?utf-8?B?c0hYZlo1ZFpRTzEvMmNlbVJnMDlzVDlBd3F1dnFuNXg5MHNSKzVJVkFZaWly?=
 =?utf-8?B?akVDaE96aHg4M3NmZEdXYzhnYVVvbm9sWnhUYXBLL095VDhEM2c4czM0bk95?=
 =?utf-8?B?OVBUd3VCVUhtUm5oaVhGVkN5c285YklIWWhPN3R3V3Bld3lYcS9nNWloWXVE?=
 =?utf-8?B?ZUQwRmpHVC9qU3dBR3M4T1hJVXBKRk84a0xyL284aU1jbFJ5UVFjMzdNSThM?=
 =?utf-8?B?aU4zT2FaYTVMUmUxaStnZ2NPdEFBclluRm41V2dKbUR4d0pXdE5pbXVsUUYx?=
 =?utf-8?B?a1VPOVExK1J3cjdaRkJTa05PaTRpQW5ON3JiRHNxc05KRXIxYUJqdGFOaWlI?=
 =?utf-8?B?YUh0dllpWFovNlR4LzVZd2FWblFyTjVTa09zSitBQkVZMVp2MjJZb0FTeFhE?=
 =?utf-8?B?OXpNNkpTV2NBRGJsSXFyZ1gya0RvMWtuVEltaHFwUXUrQ2xIeStiazhyenNv?=
 =?utf-8?B?VFlRSEMwSDdXMEJhQmUxTWRYUm55Z2U5SHV3NzV6STlSeFdBREJMMUpieWhw?=
 =?utf-8?B?TXhWY24xZ2ZSVkoxRmRTYSs0MHFlVlAyU3Nxck8vNGlYSUdGUXJ4NEJZR2Qz?=
 =?utf-8?B?cUR0aEl3SnN1ci9VMXNNQVMyMGxGbGVpUEtJeFZ4Mmp4UW9nemNIdWFUUGpy?=
 =?utf-8?B?U3pmWWVIOVBXTDhBWWpOTFRRZGhFcFFWOGZxUkpncTJjdEFoeW1xY1p4MElL?=
 =?utf-8?B?Y2krQjFxdWpsc3FoVUxkMU51bFNlb1BnSXlURGRzYStDTEliWEI4dmlSemgx?=
 =?utf-8?B?bGZGV2NkdGFQWEVNdGJ5N1VJeWgzRVA0WWtxQmVWYm5KNEwwRHdYT2JuOFlO?=
 =?utf-8?B?UE1PL2FRL2ZNa2EyR25OM08vaWZHQ0drZHh3aTR2UFA1Z2dub0FXOWtLanRX?=
 =?utf-8?B?RWdoNVdmeXpJb28rclUzM3V2ZHFmN1RaSzFwTG1mV3lXRjEwYXNoWXBKV3Ju?=
 =?utf-8?B?eWw4cEhGY2o5S1RmVEpuUGdVanE0T3didXpaMUU5NWlUMytEUGlWMWU2cFRz?=
 =?utf-8?B?M2tjN0laMTdiK1ZGdUZCNitnbkZORmF4U01hNDFhYkRFdkpTL0ZDMVJ5bWRj?=
 =?utf-8?B?NWJhVVg2dzlOV3ZFbnU3dW55RUVjNjNGYWw5YXJVakJBSmFBUEtkM1M3bVZD?=
 =?utf-8?B?N0hzd0F0VFBvczd6V29NV3p1djhtSDhjU2ZpTGZNbk1nb1ZnNDRQQWNYTUNL?=
 =?utf-8?B?amdlMFFMalVPcUk4SVRqT0dHWWQ2bzBuN05pNGk2aVZOWVNoVWprTmhpQkhJ?=
 =?utf-8?B?ei85MEhmZE0rM052S3BQdDQvTytBVUhUZE5adnIwKzJjNzlCSnlsZXVDdVBy?=
 =?utf-8?B?NEhrWnRrc3V0b1VEM3VBWlNpYlRPY0QyYXhOQWREVjJrWjBWQmszZVJkdXp4?=
 =?utf-8?B?M1dLT1ErSi9DK3ExeVpTZ2R5STY5eHdTUU44c2phb05WVkpvcG12UWV0L2JU?=
 =?utf-8?B?d3ozYXR4QkZETEJobkQ2RG16WGlZaTJGbnd6R092bUp1alVlQ1dVQlZxMXZI?=
 =?utf-8?B?dEM1UXE2TjBWTTloS2U5eG9FRUd2NUc5UGxMaXAwZ055RjRRUkFXZkVGbDZa?=
 =?utf-8?B?VENaUmEwMU9MZnM0c2tVcUtTTWNqYTdUaHZJSDRqV1VROVV0djF2SmR4T1hU?=
 =?utf-8?B?RTBYb2p5UmJ3Ni8xeFpOQmlvbEN5MEoya0J0bEg3aUUvM1lyM3VXbHVPSmFz?=
 =?utf-8?B?WUJieW8vUWNwOTlQUXQ3dU84NERUMUVheTdGSjNmVGxETmFiQ0I4bmpySzl1?=
 =?utf-8?B?QmtZUVUzL0xwV1hlRTlweWJNUDYya3dQTFZTOUVlMXc3QVdnTWh4QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IvPy6bvlbvcWNxGYjIs2vWBRGOFyr3Y5cmwqznAzovemEkZptcEtMGt6HFdImqYTb0dbNOpdi7eF0+uUBadqdfUfLpv6qGm7HzkR9i3Vudw1zqlKnPEDWSoHInZvZouZ1Ph11OGXnsTNgBPfFGcQMDojMuVe5tiFX7tCtxiQU7x9YULzG/eA+a7BBX1BoOpQnXUuEZZex1+2w/J2YtpOfhdtWWmDmpj4cxW54YFwLWqpE2+eWXhNM69Q1DCrcBSIsIhTUotdqGupUToWfA63sV0sc6/+4eJvyvCP4Xp44IuGJYwS7N35PZlEax8/VSGjHvgh5AQmAoXlPOqP2pVYsw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB5036.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4884543a-9b88-4aed-b19a-08df658952dc
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 08:54:18.4878 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rU13VmLQCr7AXTBRmiHlHlhiUuDeANHJgEDX97n3hB/xRLNi1EZvaouYf4kcgtqWzCUqsxxuqmhKQlGmx4opmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6373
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBzYXNoaWtvLWJvdEBrZXJuZWwu
b3JnIDxzYXNoaWtvLWJvdEBrZXJuZWwub3JnPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIg
MjQsIDIwMjYgMjo0OSBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTcvMTldIGRybS9pOTE1L2RwOiBEb24ndCBsaW1pdCB0aGUg
TGluayBNL04gcmF0aW8gd2l0aA0KPiB0aGUgc3ltYm9sIFRHDQo+IA0KPiBUaGFuayB5b3UgZm9y
IHlvdXIgY29udHJpYnV0aW9uISBTYXNoaWtvIEFJIHJldmlldyBmb3VuZCAyIHBvdGVudGlhbCBp
c3N1ZXMgdG8NCj4gY29uc2lkZXI6DQo+IC0gW0xvd10gZHJtL2k5MTUvZHA6IGJyb2tlbiBOVUxM
IGNydGNfc3RhdGUgTVNUIGhhbmRsaW5nIGluDQo+ICAgaW50ZWxfZHBfY2FuX3N1cHBvcnRfbV9u
KCkNCj4gLSBbTG93XSBkcm0vaTkxNS9kcDogdW5jb21wdXRlZCBwb3J0X2Nsb2NrIGFuZCBpc19t
c3Q9ZmFsc2UgaW4gTS9OIGxpbWl0DQo+ICAgZGVidWcgbG9nDQo+IC0tDQo+IA0KPiBjb21taXQg
ODZiYzc2OGRlYzY0NGQ4YTMyYWZlNzdlZTc1YWUxZjMzMTRlZTI4Mw0KPiBBdXRob3I6IEFydW4g
UiBNdXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiANCj4gZHJtL2k5MTUvZHA6IERv
bid0IGxpbWl0IHRoZSBMaW5rIE0vTiByYXRpbyB3aXRoIHRoZSBzeW1ib2wgVEcNCj4gDQo+IFRo
aXMgY29tbWl0IHVwZGF0ZXMgdGhlIERQIExpbmsgTS9OIHJhdGlvIGxpbWl0IGhlbHBlcnMgdG8g
dGFrZSB0aGUgY29ubmVjdG9yDQo+IGFuZCBsaW5rIHJhdGUgc28gdGhleSBjYW4gcmV0dXJuIElO
VF9NQVggd2hlbiB0aGUgc3ltYm9sIGJhc2VkIHRpbWluZw0KPiBnZW5lcmF0b3IgaXMgdXNlZCwg
YW5kIHNraXBzIHRoZSBNL04gY2hlY2sgaW4gTVNUIG1vZGUgdmFsaWRhdGlvbiB3aGVuIHRoZQ0K
PiBzeW1ib2wgdGltaW5nIGdlbmVyYXRvciBpcyBhY3RpdmUuDQo+IA0KPiA+IGRpZmYgLS1naXQg
YS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4IDEwZTE0NWQ4OWNjMTMu
LjdhZmQzMzAzYjk5MjIgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kcC5jDQo+IA0KPiBbIC4uLiBdDQo+IA0KPiA+IEBAIC0xMzQ2LDExICsxMzUyLDE0IEBA
IGludGVsX2RwX2Nhbl9ieXBhc3NfbV9uX2xpbWl0KHN0cnVjdA0KPiBpbnRlbF9kaXNwbGF5ICpk
aXNwbGF5LCBpbnQgbGlua19yYXRlLA0KPiA+ICAJCWludGVsX2Rpc3BsYXlfY2FuX2J5cGFzc19t
X25fbGltaXQoZGlzcGxheSwgbV9uX3JhdGlvLA0KPiA+IGNwdV90cmFuc2NvZGVyKTsgIH0NCj4g
Pg0KPiA+IC1ib29sIGludGVsX2RwX2Nhbl9zdXBwb3J0X21fbihzdHJ1Y3QgaW50ZWxfZGlzcGxh
eSAqZGlzcGxheSwNCj4gPiArYm9vbCBpbnRlbF9kcF9jYW5fc3VwcG9ydF9tX24oY29uc3Qgc3Ry
dWN0IGludGVsX2Nvbm5lY3Rvcg0KPiA+ICsqY29ubmVjdG9yLA0KPiA+ICAJCQkgICAgICBjb25z
dCBzdHJ1Y3QgaW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSwNCj4gPiAgCQkJICAgICAgaW50
IHBpeGVsX2Nsb2NrLCBpbnQgbGlua19yYXRlKSAgew0KPiA+IC0JaW50IG1heF9tX25fcmF0aW8g
PSBpbnRlbF9kcF9nZXRfbWF4X21fbl9yYXRpbyhkaXNwbGF5KTsNCj4gPiArCXN0cnVjdCBpbnRl
bF9kaXNwbGF5ICpkaXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShjb25uZWN0b3IpOw0KPiA+ICsJ
Ym9vbCBpc19tc3QgPSBjcnRjX3N0YXRlICYmDQo+ID4gKwkJICAgICAgaW50ZWxfY3J0Y19oYXNf
dHlwZShjcnRjX3N0YXRlLCBJTlRFTF9PVVRQVVRfRFBfTVNUKTsNCj4gPiArCWludCBtYXhfbV9u
X3JhdGlvID0gaW50ZWxfZHBfZ2V0X21heF9tX25fcmF0aW8oY29ubmVjdG9yLCBpc19tc3QsDQo+
ID4gK2xpbmtfcmF0ZSk7DQo+ID4gIAllbnVtIHRyYW5zY29kZXIgY3B1X3RyYW5zY29kZXIgPSBU
UkFOU0NPREVSX0E7DQo+ID4gIAl1MzIgbGlua19tLCBsaW5rX247DQo+ID4gIAlpbnQgbV9uX3Jh
dGlvOw0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IFNob3VsZCBpbnRlbF9kcF9jYW5fc3VwcG9y
dF9tX24oKSBoYW5kbGUgTVNUIGNvbm5lY3RvcnMgd2hlbiBjcnRjX3N0YXRlIGlzDQo+IE5VTEw/
DQo+IA0KPiBEZXJpdmluZyBpc19tc3Qgc29sZWx5IGZyb20gY3J0Y19zdGF0ZSB0cmVhdHMgTVNU
IGNvbm5lY3RvcnMgYXMgU1NUIHdoZW5ldmVyDQo+IGNydGNfc3RhdGUgaXMgTlVMTCwgZm9yY2lu
ZyBtc3RfY29ubmVjdG9yX21vZGVfdmFsaWRfY3R4KCkgdG8gZHVwbGljYXRlIHRoZQ0KPiBpbnRl
bF9kcF91c2Vfc3ltYm9sX3RnKCkgY2hlY2sgZXh0ZXJuYWxseSBhbmQgdGhlbiBjYWxsDQo+IGlu
dGVsX2RwX3VzZV9zeW1ib2xfdGcoKSBhIHNlY29uZCB0aW1lIHdpdGggaXNfbXN0PWZhbHNlIHdo
ZW4gdGhhdCBjaGVjaw0KPiBmYWlscy4gIFBhc3NpbmcgYW4gZXhwbGljaXQgaXNfbXN0IHBhcmFt
ZXRlciAobWF0Y2hpbmcNCj4gaW50ZWxfZHBfdXNlX3N5bWJvbF90ZygpKSBvciBjaGVja2luZyBj
b25uZWN0b3ItPm1zdC5kcCB3aGVuIGNydGNfc3RhdGUgaXMNCj4gTlVMTCB3b3VsZCBrZWVwIHRo
ZSBzeW1ib2wgVEcgZXhlbXB0aW9uIGluIG9uZSBwbGFjZSBhbmQgZHJvcCB0aGUgZHVwbGljYXRl
DQo+IGd1YXJkIGluIG1zdF9jb25uZWN0b3JfbW9kZV92YWxpZF9jdHgoKS4NCj4gDQpEb25lIQ0K
DQo+IFsgLi4uIF0NCj4gDQo+ID4gQEAgLTI5MDksNyArMjkyMiw4IEBAIGludGVsX2RwX2NvbXB1
dGVfbV9uX3JhdGlvX2xpbWl0cyhzdHJ1Y3QNCj4gaW50ZWxfZHAgKmludGVsX2RwLA0KPiA+ICAJ
CWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwNCj4gPiAgCQkJICAgICJbQ09OTkVDVE9SOiVkOiVz
XSBObyBsaW5rIGNvbmZpZyB3aXRoIGEgTGluaw0KPiBNL04gcmF0aW8gPD0gJWRcbiIsDQo+ID4g
IAkJCSAgICBjb25uZWN0b3ItPmJhc2UuYmFzZS5pZCwgY29ubmVjdG9yLT5iYXNlLm5hbWUsDQo+
ID4gLQkJCSAgICBpbnRlbF9kcF9nZXRfbWF4X21fbl9yYXRpbyhkaXNwbGF5KSk7DQo+ID4gKwkJ
CSAgICBpbnRlbF9kcF9nZXRfbWF4X21fbl9yYXRpbyhjb25uZWN0b3IsIGZhbHNlLA0KPiA+ICsJ
CQkJCQkgICAgICAgY3J0Y19zdGF0ZS0+cG9ydF9jbG9jaykpOw0KPiA+DQo+ID4gIAkJcmV0dXJu
IGZhbHNlOw0KPiA+ICAJfQ0KPiANCj4gW1NldmVyaXR5OiBMb3ddDQo+IENhbiBjcnRjX3N0YXRl
LT5wb3J0X2Nsb2NrIGJlIHplcm8gb3Igc3RhbGUgaGVyZT8NCj4gDQo+IGludGVsX2RwX2NvbXB1
dGVfbV9uX3JhdGlvX2xpbWl0cygpIGlzIGNhbGxlZCBmcm9tDQo+IGludGVsX2RwX2NvbXB1dGVf
Y29uZmlnX2xpbWl0cygpIGZvciBib3RoIFNTVCBhbmQgTVNUIGJlZm9yZSBsaW5rIHJhdGUNCj4g
c2VsZWN0aW9uIHNldHMgY3J0Y19zdGF0ZS0+cG9ydF9jbG9jay4gIGludGVsX21vZGVzZXRfcGlw
ZV9jb25maWcoKSB6ZXJvZXMNCj4gcG9ydF9jbG9jayBpbml0aWFsbHksIGFuZCByZXRyeSBwYXRo
cyBzdWNoIGFzIHRoZSBEU0MgZmFsbGJhY2sgaW4NCj4gaW50ZWxfZHBfY29tcHV0ZV9saW5rX2Zv
cl9qb2luZWRfcGlwZXMoKSBjYW4gbGVhdmUgYSBzdGFsZSByYXRlIGZyb20gYQ0KPiBwcmV2aW91
cyBmYWlsZWQgYXR0ZW1wdC4NCj4gDQo+IEhhcmRjb2RpbmcgaXNfbXN0PWZhbHNlIGFuZCBwYXNz
aW5nIHRoYXQgcG9ydF9jbG9jayB0bw0KPiBpbnRlbF9kcF9nZXRfbWF4X21fbl9yYXRpbygpIGRv
ZXMgbm90IG1hdGNoIHRoZSBjYW5kaWRhdGUgY29uZmlncyBjaGVja2VkIGluDQo+IHRoZSBsb29w
LCBhbmQgb25jZSBpbnRlbF9kcF91c2Vfc3ltYm9sX3RnKCkgaXMgZW5hYmxlZCBhIHN0YWxlIFVI
QlIgcmF0ZSBpbg0KPiBwb3J0X2Nsb2NrIGNhdXNlcyB0aGlzIG1lc3NhZ2UgdG8gbG9nIElOVF9N
QVggKDIxNDc0ODM2NDcpLiAgTG9nZ2luZyB0aGUNCj4gcGl4ZWwtYmFzZWQgVEcgbWF4IE0vTiBy
YXRpbyBkaXJlY3RseSB3b3VsZCBhdm9pZCBkZXBlbmRpbmcgb24gY3J0Y19zdGF0ZS0NCj4gPnBv
cnRfY2xvY2suDQo+IA0KRG9uZSENCg0KVGhhbmtzIGFuZCBSZWdhcmRzLA0KQXJ1biBSIE11cnRo
eQ0KLS0tLS0tLS0tLS0tLS0tLS0tLS0NCg==
