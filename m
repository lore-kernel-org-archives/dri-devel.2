Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEC0606A330
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 09:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NeNaPoy2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4863910F440;
	Tue, 29 Dec 2026 09:04:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A69210F43E;
 Tue, 29 Dec 2026 09:04:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798535055; x=1830071055;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=feYK3iTO4u0UcNuCG4E4KTS7hW2J45wiDyg47BrzUzY=;
 b=NeNaPoy2hDLWSP+jbmC8PUkKEdjfrB7xJTo64JBd6w0la4GLg+MaW2Ci
 AKz/WFx6hHjf0ir8dWftvGXz4S4gx0s1dHqgZFQshgXCRcxrue1md8pS5
 Mp9+RbA4njUjgmny8bdZqG9yKU6TcN2AqUiDHh/df4zqNZXZl4vJZHYLw
 77HDgccyHlUCkHy0j3W/BYSBDYg8dcsmliQhb1VFLZwuEYxpVazE/lUjk
 1C+x+aMIYZScrnZPhPEwqlCoSyv6viaQZQR24CpMEZ+saquwe1FZ3XKuU
 GqfhTZXhS3lT29DgLtBu6uPS7yZC6MqRh/31EP/t+Pb4Mv4wvUk+bPI+Q A==;
X-CSE-ConnectionGUID: p/XmLmI3Rl6d8nupGGBIKw==
X-CSE-MsgGUID: kO7wxmRQT/usUE72vi7U7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7604205"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7604205"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 01:04:15 -0800
X-CSE-ConnectionGUID: 5uW0k+MpT/O0MHDV40nhaw==
X-CSE-MsgGUID: L2iZuKuyR2K1CpQZnhqnQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20582630"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 01:04:15 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 01:04:14 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 01:04:14 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.26) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 01:04:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wgKYer0FsIFRDeYvjvtWUXdGWNX59ayrIGCjeogVeeYmRi745KQKdML87j2g1uqb76mk5ZocDfZUh+RDXGRpxwaBWuiKK3zZvRjV4odBMtluVgB/xDgTzc8vqcHAk1ry8YpVhC/HuDxmrCBEbP2jTEF8dHTSTFuXrcfdNFP4u1Ckx/hOf02bLfIheImyWRg7UH7yjgEC5gHQRXYeW63/QOWj4K44LS8g+rjkPxBDFGd45llCQcDHrDYRwTK/y26I7BXwtwdrJfJs1M44SHtCSaf57gy71atSIq6gnM6frLjnmmlmw+Op8KxdTiAP+Q0rhFdxoSENMrCs/mTW4BiVNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=feYK3iTO4u0UcNuCG4E4KTS7hW2J45wiDyg47BrzUzY=;
 b=AyTa7ho4kHr+EElYzSaCIyacfFmRkRmlK77IZLrZ66Makss2a/kf/AjnbB3he3kkgeC1usXrw6bANLmhFDCF3V0HoR3fPMdiuWpcszEyZaB3h8jKOcuq5VZwPj6T0F6zxv2e9zbwhNQ1ltdErbkoxJyTuYqsfLCErOd7F8qYVaHjKEZnwQw+rtjlOMv+BLtAxe6ow10AKjbQDzJNF7QBjvYbYyRJm+jd9eShz6SkE5XUjVzZEhv5cVpsr5wlp7wzIV3mPU96qdA+8eBIIvirJml6/kQuOOsyUUg5MoPZxNaibFx4A8R4PLyh6dLuABmLj8HRmQfymmMTM1qseW76Zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA2PR11MB5036.namprd11.prod.outlook.com (2603:10b6:806:114::24)
 by PH8PR11MB6973.namprd11.prod.outlook.com (2603:10b6:510:226::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 09:04:11 +0000
Received: from SA2PR11MB5036.namprd11.prod.outlook.com
 ([fe80::1597:1a41:96a5:2b93]) by SA2PR11MB5036.namprd11.prod.outlook.com
 ([fe80::1597:1a41:96a5:2b93%6]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:04:11 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: RE: [PATCH v8 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
Thread-Topic: [PATCH v8 19/19] drm/i915/dp: Add a connector debugfs knob to
 disable the DP symbol TG
Thread-Index: AQHdk4WM8ac97hL5BkuPL3XenSdVa7dr6X8AgAfV8tA=
Date: Tue, 29 Dec 2026 09:04:11 +0000
Message-ID: <SA2PR11MB50364EB27E159B552CA84196BA21A@SA2PR11MB5036.namprd11.prod.outlook.com>
References: <20261224-vlk-64036-dp-symbol-tg-v8-0-c193173c6215@intel.com>
 <20261224-vlk-64036-dp-symbol-tg-v8-19-c193173c6215@intel.com>
 <sashiko-outbox-287130@kernel.org>
In-Reply-To: <sashiko-outbox-287130@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA2PR11MB5036:EE_|PH8PR11MB6973:EE_
x-ms-office365-filtering-correlation-id: 21ec549c-b632-4a87-4cdc-08df658ab479
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|18002099003|22082099003|38070700021|260925022911599003|10067099003|260925021911599003|261022105027099003|261022075727099003|261021121427099003|260925021311599003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|6133799003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: q/PMas+hIEKl1FE4jimdIKpF+2GSyTO/PnNLwiETzbszWOIDU+ue3ELmtX8QMNcrKkH7ZdbSiF4rL2fhwdgql5jqtpx4B4HhVi7nnBxwIEfJTLzB53Ydi72SSHyWeqsCgbZVt6Q14o8zFMzL0T7p6DhlLChd6Wplls2d/QVhTjhP3bQBA3KAFHdO9XKWXFh7E0v05odgijWN4nIxJZB2np9p69enw8A3zVBIYgQ28HdQf96wZbGmCmKXQ74ATd778bGkl4am1fWP/7QnJIRqe19Dvb6/2LPJzXy+qV2/qfUQGDQixPd/TrKGhJrzXxQHaejd79wEmRXChb1wSUI4YPBqoKIhZn10xVBfhLb71dO9s89rvoaoTisZULHhr7B20atP12l+8N3HMxxD8rmFW+/39MVZU4nIWu6xpYdgutFY1SFRSdHCpU1S5fMkwych6K31oVK4n1pnWGqE7WLZFqrqW96LYq/eFu4mo2yIFBWTZEYxptks/4gBb/Rn3yx4bfcFazpGlis2ncJLrKkYmEB9inxTSfkn3qDLt5cyqgFUwzRK9Llx993omRPNch1+rGBZq8ZyM+l7UEJHGXntcE1wux67Nx2gbxjn140fJ4kPbR1os6PBch7e7Yv9ZqRWn54YbUh2GkelqhZ+ug/3yq3JUYQu+O23DvoYRDDUBrc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA2PR11MB5036.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(260925022911599003)(10067099003)(260925021911599003)(261022105027099003)(261022075727099003)(261021121427099003)(260925021311599003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QVBJRXdyYTVlQjVjdjJ2YWc0UG5CZHRQMHZNZW5hSmNqVUJuaHhocFNORWxY?=
 =?utf-8?B?K3J2MThxOU1FS2ZWSjZlWVFyNDF5U3pObXpiUjJ5NmVsUUlORG5ZSnhoN01h?=
 =?utf-8?B?eDhEaFBNY3JzNzBCbG9rdGhEVWkwQkVyRjJUZ0JvcCtUaTROMU04RDRtaDR6?=
 =?utf-8?B?dUw4M0tSSVdkWDJJSXVXZWZ6aVg1RUtLWlRHaGs1dDJieEZwaGdsMUlXd1c1?=
 =?utf-8?B?RVFBSWpiTnV1bUs5R2lIdVBhOUlQODg3L3h0UUlVUXhtMGdrd1dRalV0QjJt?=
 =?utf-8?B?azNaZmhzQTY4a2p6empQNHV4K2pwT1dLZU1OOXZoaVFWZ1NEVUZJb3JGSU82?=
 =?utf-8?B?clUyS1JMcGdzZFhicHBta25OYWtWOU9jTmVCTEhVZlQ1QXd0eWZMWXgvUllF?=
 =?utf-8?B?WVB1TzFIcGxsYkt4MXBWNnZDYUFlNWxjc3l1SzN5R2puWjJMbWt0RmZaeUhD?=
 =?utf-8?B?bHNsb3hHbThuUlVaMWliZ2dRNnNrazA0VzVHdlRXSzdVNjY3anFiRzhoNjVJ?=
 =?utf-8?B?eHdZcTltbnhvMlRzMmlRTTBRcEVZamdlU1g3TmcxUW5FdFo1M1NyWGc3TDdV?=
 =?utf-8?B?ZktPazd0dHVNdnNKNjR3S1BDeVBHUFRKbG5GamhsUkNjVkNpZ092SVpsM2kv?=
 =?utf-8?B?OE41bk1oeWhxZEpVZm8rbzQzMjgxT0lPOE9IN0FjaS9vRzZoMkM0MmtzaGcz?=
 =?utf-8?B?ajRrZWt1ZFpGS015WW5OQ3RiNlhUdnIrYm8vU3ZuK0Uyd2tBYThQcGppZXBk?=
 =?utf-8?B?UTRMMWZNTEpwZDBLRjh3RnB0RkI2ZUdqNzRSd1pXaSsxNnBIazdmc3REK0hj?=
 =?utf-8?B?L3hhbUVTb2VHdHBJVjJKdnhyOW9kZEV5UGZqekRwS0RlcEcwVHROU0tidGpn?=
 =?utf-8?B?ajFRSHo3ekFrUnlnV2EwQUxvTk1hbFhqTFRUUEtzOTBXMUtHSjFXbldrRTRm?=
 =?utf-8?B?WTYwdzVZSHFaSGY2dVhvZGxDaHkvVFFnU0VKTGlrWFBIckU0aFBOK2hEZ1ZC?=
 =?utf-8?B?aVN2TVNHWTl5OXBWSmNjYUJtOEl0NTZXbjMwakhqRFNReGJMYjlieUdMblpk?=
 =?utf-8?B?Uk1IMGl3TkhqK3o4YytXakJWUTBEUnh4SFovV0lzaTdZTTFjTFQwUWtnRzdS?=
 =?utf-8?B?VlJmbmM4aXRESUp1RzZLNWlOMUIvNnpmaCt5Y085NDc5MEc5T1RrRk95SDBn?=
 =?utf-8?B?MGorRFhBS1hFSGFCUUZybk9TOVVVY3FwaE5EN1I1YzY2UjZvVVJoNkVXejBv?=
 =?utf-8?B?STJ1Z3ZyUng3aHRxWkh4cFFBbFRNOTVFSzJCSjhrZ0lhNXA3RG5uOGZlbis2?=
 =?utf-8?B?T01HQnVCOU8vaGI1NlJUVVBpUmZFd1IzQm80eGJRUkFqM2ZzU1dnZVJuSjdZ?=
 =?utf-8?B?OHcwVGFRSitZclRvbkR1T1RZU0JaYUZjWlBnWk8rR2F2OWlNMDlqNGhock1V?=
 =?utf-8?B?MUVpYjhJd1g4c0sya09xaWZzY3N1d3UyTXo1RVFnOCtXaUdvUitJdnoyUnRO?=
 =?utf-8?B?WitLdlIrWk9vRXlNWEQ5WG5nQnBDakpLMVRpQWhIc3ZpR3E1NHhmTnJrR2xP?=
 =?utf-8?B?WFhVQm9pSmZhMGNXRGZ0SHFRREhBUGZoY28xT1JySHhyaEVWc3pia3h5V0Y4?=
 =?utf-8?B?WnMxaC90cEVDZUJGVDk3dS95UjR1anRneEFDcDJTSkZXd09odWNQaEh4dlIz?=
 =?utf-8?B?YjY4NkVvMU8xdjVmcVZ6ckRCajBWNXhtTTZsRUxmbE9HY1Rjckd3cUZFcUpa?=
 =?utf-8?B?dGYzcGR3c2hSZThyTnFhS1QwMVpHa0l3M0h2ZmxoSnBheE41RjA5UTBZenho?=
 =?utf-8?B?TTlmeitmVWprN0pCTTNCazRFWTNmdnhPRTYvRytyamVzekpJRUJrWkRhZHdL?=
 =?utf-8?B?R244OHRMSTNpMnEyekdETWczRlRWSzJ5Tk0zNDFwUHk1czNDUlBIeTRhY2tt?=
 =?utf-8?B?bVNIeENTYUlvUFhKQS9XOG9yNEdHR2JMd3BkdUpKSlZkZmJERHhMTVZoSi9R?=
 =?utf-8?B?MzVVc1dRR0hzdVNROHQ2dmFVQWZIZEpWZSt3OUcxYmRkS2M0ZU1adElmQUs3?=
 =?utf-8?B?c0tHMlRpcjhmLzVuS2ZrRmRXeVJ0R0N4VjM0N0hoUktEemx4TUpRcENpelJQ?=
 =?utf-8?B?YXRrOXFzNjZ0Z1czc2NsUHRtWWxWWkNvd1ArbnFJRDZoMXI0eVUvZmNDR01l?=
 =?utf-8?B?bWVpdFdIWUx2NTBuQXlvaU93VVVhRVpMQ2lmdUhtNzJRd0RRaDNyUHVjUmtL?=
 =?utf-8?B?am1FOGcwREJPMDFibEtJbU5HdU5KSWdrYzVTZDFOdmNtWDJpbXByeUZkQ1ZN?=
 =?utf-8?B?ZGNFYWU5Ym5CSDh4Q3QyVSsyL0FscFV5YzVOTSthQnFhRjNyN2N5dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GDvlQvTjG2wz6/lqWWu9dyvBnbeAbRGNIeTL1NNgfoAuC5SufolFzMGw2BNGXzzpUvwviimBsJP/T7BuxQC19gAaRAyZC0ArnuP6GPZTbW+/ynJBkYSSsFqtTCQouqOfV4687hgPmJkToQMRi4nTfXvwUbwdkFxTR+yDZyb69f+DXitT+GO/P1q3JKfti5sfS+qh5H+Dutxd1WSQtTBT3ZvP2iF6SCRvCYq/QzvezxyuRIz6BCjCF3BoyCdNUyqGtGkDuSGSRli9bO7RiQesEaHSkccFWFNkWO4WYaZjXDsUEtgxuRgKg0KIJ2EqIkmouqj41+1h0pNEIy/X6deynw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA2PR11MB5036.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21ec549c-b632-4a87-4cdc-08df658ab479
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 09:04:11.7132 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FKUJhNyKKySp08uYWv2vZeXegkMV6iw8eQonohLD9X6aq5p8nVmIK+YemZAu/e+mubvInaiIj1+TMEYZyZMlbw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6973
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
MjQsIDIwMjYgMjo1MiBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50
ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjggMTkvMTldIGRybS9pOTE1L2RwOiBBZGQgYSBjb25uZWN0b3Ig
ZGVidWdmcyBrbm9iIHRvDQo+IGRpc2FibGUgdGhlIERQIHN5bWJvbCBURw0KPiANCj4gVGhhbmsg
eW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgNCBwb3Rl
bnRpYWwgaXNzdWVzIHRvDQo+IGNvbnNpZGVyOg0KPiAtIFtIaWdoXSBkcm0vaTkxNS9kcDogTlVM
TCBkZXJlZiBpbiBpbnRlbF9kcF9zdHJlYW1fbGlua19yZXF1aXJlZCgpIGZvcg0KPiAgIE1TVCB0
dW5uZWxzDQo+IC0gW01lZGl1bV0gZHJtL2k5MTUvZHA6IHVubG9ja2VkIGk5MTVfZHBfZGlzYWJs
ZV9zeW1ib2xfdGcgd3JpdGVzIHJhY2UNCj4gICBhdG9taWMgY2hlY2tzDQo+IC0gW01lZGl1bV0g
ZHJtL2k5MTUvZHA6IHR1bm5lbCBpbml0aWFsIEJXIHVzZXMgbGl2ZSBkaXNhYmxlX3N5bWJvbF90
Zw0KPiAgIG92ZXIgY3J0Y19zdGF0ZQ0KPiAtIFtMb3ddIGRybS9pOTE1L2RwOiBpOTE1X2RwX2Rp
c2FibGVfc3ltYm9sX3RnIGNyZWF0ZWQgd2l0aG91dA0KPiAgIEhBU19EUF9TWU1CT0xfVEcNCj4g
LS0NCj4gDQo+IGNvbW1pdCBjMTc2MDVlM2Y1NjJiMTg5N2VkNzg0MDJjMzkzNDIxMmE0NTg1NzNh
DQo+IEF1dGhvcjogQXJ1biBSIE11cnRoeSA8YXJ1bi5yLm11cnRoeUBpbnRlbC5jb20+DQo+IA0K
PiBkcm0vaTkxNS9kcDogQWRkIGEgY29ubmVjdG9yIGRlYnVnZnMga25vYiB0byBkaXNhYmxlIHRo
ZSBEUCBzeW1ib2wgVEcNCj4gDQo+IFRoaXMgY29tbWl0IGFkZHMgYSBwZXItY29ubmVjdG9yIGk5
MTVfZHBfZGlzYWJsZV9zeW1ib2xfdGcgZGVidWdmcyBmaWxlIGZvcg0KPiBEUCBhbmQgZURQIGNv
bm5lY3RvcnMgYW5kIGNoZWNrcyBpdCBpbiBpbnRlbF9kcF91c2Vfc3ltYm9sX3RnKCkgdG8gYWxs
b3cNCj4gZmFsbGluZyBiYWNrIHRvIHRoZSBwaXhlbCBiYXNlZCB0aW1pbmcgZ2VuZXJhdG9yLg0K
PiANCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9k
aXNwbGF5X2RlYnVnZnMuYw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRl
bF9kaXNwbGF5X2RlYnVnZnMuYw0KPiA+IGluZGV4IDMyODk1MzU2NTBhYTIuLjQ4YzNiMWRkYWU2
ODggMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9k
aXNwbGF5X2RlYnVnZnMuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfZGlzcGxheV9kZWJ1Z2ZzLmMNCj4gPiBAQCAtMTM1NCw2ICsxMzU0LDkgQEAgdm9pZCBp
bnRlbF9jb25uZWN0b3JfZGVidWdmc19hZGQoc3RydWN0DQo+IGludGVsX2Nvbm5lY3RvciAqY29u
bmVjdG9yKQ0KPiA+ICAJICAgIGNvbm5lY3Rvcl90eXBlID09IERSTV9NT0RFX0NPTk5FQ1RPUl9l
RFApIHsNCj4gPiAgCQlkZWJ1Z2ZzX2NyZWF0ZV9maWxlKCJpOTE1X2pvaW5lcl9mb3JjZV9lbmFi
bGUiLCAwNjQ0LCByb290LA0KPiA+ICAJCQkJICAgIGNvbm5lY3RvciwgJmk5MTVfam9pbmVyX2Zv
cHMpOw0KPiA+ICsNCj4gPiArCQlkZWJ1Z2ZzX2NyZWF0ZV9ib29sKCJpOTE1X2RwX2Rpc2FibGVf
c3ltYm9sX3RnIiwgMDY0NCwNCj4gcm9vdCwNCj4gPiArCQkJCSAgICAmY29ubmVjdG9yLT5kcC5k
aXNhYmxlX3N5bWJvbF90Zyk7DQo+ID4gIAl9DQo+ID4NCj4gPiAgCWlmIChjb25uZWN0b3JfdHlw
ZSA9PSBEUk1fTU9ERV9DT05ORUNUT1JfRFNJIHx8DQo+IA0KPiBbU2V2ZXJpdHk6IExvd10NCj4g
U2hvdWxkIGk5MTVfZHBfZGlzYWJsZV9zeW1ib2xfdGcgYmUgZ2F0ZWQgb24gSEFTX0RQX1NZTUJP
TF9URyhkaXNwbGF5KT8NCj4gDQpEb25lIQ0KDQo+IFdpdGhvdXQgdGhhdCBjaGVjaywgdGhlIHdy
aXRhYmxlIGRlYnVnZnMgZmlsZSBpcyBjcmVhdGVkIG9uIGFsbCBwcmUtWGUzcA0KPiBwbGF0Zm9y
bXMgKERJU1BMQVlfVkVSIDwgMzUpIHdoZXJlIGludGVsX2RwX3VzZV9zeW1ib2xfdGcoKSBhbHdh
eXMgcmV0dXJucw0KPiBmYWxzZS4gIFdyaXRlcyBzdWNjZWVkIHdpdGggbm8gZWZmZWN0LCBhbmQg
dXNlcnNwYWNlIG9yIElHVCBjYW5ub3QgdXNlIGZpbGUNCj4gcHJlc2VuY2UgdG8gZGV0ZWN0IHN5
bWJvbCBURyBzdXBwb3J0LCB1bmxpa2Ugc2libGluZyB2ZXJzaW9uLWdhdGVkIGVudHJpZXMgc3Vj
aA0KPiBhcyBpOTE1X2RzY18qIGluIHRoZSBzYW1lIGZ1bmN0aW9uLg0KPiANCj4gW1NldmVyaXR5
OiBNZWRpdW1dDQo+IENhbiBjb25jdXJyZW50IHdyaXRlcyB0byBpOTE1X2RwX2Rpc2FibGVfc3lt
Ym9sX3RnIHJhY2Ugd2l0aCBhbiBhY3RpdmUNCj4gYXRvbWljIG1vZGVzZXQgY2hlY2s/DQo+IA0K
VGhpcyBraW5kIG9mIHJhY2UgZXhpc3RzIHdpdGggYWxsIGRlYnVnZnMgYW5kIHNob3VsZCBiZSBm
aW5lIHNpbmNlIGl04oCZcyBhIGRlYnVnIG9ubHkgY29kZS4NCg0KPiBkZWJ1Z2ZzX2NyZWF0ZV9i
b29sKCkgdXNlcyBkZWJ1Z2ZzX3dyaXRlX2ZpbGVfYm9vbCgpLCB3aGljaCBwZXJmb3JtcyBhIHBs
YWluDQo+IHVubG9ja2VkIHN0b3JlIHRvIGNvbm5lY3Rvci0+ZHAuZGlzYWJsZV9zeW1ib2xfdGcg
d2l0aG91dCBob2xkaW5nDQo+IG1vZGVfY29uZmlnLmNvbm5lY3Rpb25fbXV0ZXguICBXaXRoaW4g
YSBzaW5nbGUgYXRvbWljIGNoZWNrLA0KPiBpbnRlbF9kcF91c2Vfc3ltYm9sX3RnKCkgcmUtcmVh
ZHMgY29ubmVjdG9yLT5kcC5kaXNhYmxlX3N5bWJvbF90ZyBhY3Jvc3MNCj4gY291cGxlZCBwaGFz
ZXM6DQo+IA0KPiBDUFUwIChhdG9taWMgY2hlY2spICAgICAgICAgICAgICAgQ1BVMSAoZGVidWdm
cyB3cml0ZSkNCj4gaW50ZWxfZHBfbXRwX3R1X2NvbXB1dGVfY29uZmlnKCkNCj4gICBpbnRlbF9k
cF9tc3RfYndfcGFyYW1zKC4uLiBmYWxzZSkNCj4gICAgIGludGVsX2RwX3VzZV9zeW1ib2xfdGco
KSAtPiB0cnVlDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBkZWJ1Z2ZzX3dy
aXRlX2ZpbGVfYm9vbCgpDQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICp2
YWwgPSB0cnVlDQo+ICAgaW50ZWxfZHBfbXN0X2J3X3BhcmFtcyguLi4gdHJ1ZSkNCj4gICAgIGlu
dGVsX2RwX3VzZV9zeW1ib2xfdGcoKSAtPiBmYWxzZQ0KPiAgIGRybV9XQVJOX09OKC4uLiwgcmVt
b3RlX3R1IDwgZHBfbV9uLnR1KSAgPC0tIHdhcm5pbmcNCj4gDQo+IEEgZmxpcCBiZXR3ZWVuIGxp
bmsgY29uZmlnIHNlYXJjaCBhbmQgaW50ZWxfZHBfY29tcHV0ZV9zeW1ib2xfdGcoKSBjYW4NCj4g
bGlrZXdpc2UgdHJpZ2dlciBkcm1fV0FSTigpLCBmYWlsIHRoZSBtb2Rlc2V0IHdpdGggLUVJTlZB
TCwgb3IgcHJvZ3JhbSB0aGUNCj4gcGl4ZWwgVEcgd2l0aCBieXBhc3NlZCBMaW5rIE0vTiByYXRp
byBsaW1pdHMsIGFuZCB0aGUgcGxhaW4gY29uY3VycmVudCBhY2Nlc3Nlcw0KPiBhbHNvIGZvcm0g
YSBLQ1NBTiBkYXRhIHJhY2UuICBTZXJpYWxpemluZyB3cml0ZXMgd2l0aA0KPiBtb2RlX2NvbmZp
Zy5jb25uZWN0aW9uX211dGV4IChhcyBpbiBmb3JjZV9saW5rX2JwcF93cml0ZSgpKSBhbmQgdXNp
bmcNCj4gV1JJVEVfT05DRSgpL1JFQURfT05DRSgpIG9yIHNuYXBzaG90dGluZyB0aGUgZmxhZyBw
ZXIgY2hlY2sgd291bGQgcHJldmVudA0KPiB0aGlzLg0KPiANCj4gWyAuLi4gXQ0KPiANCj4gPiBk
aWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kcC5jDQo+ID4g
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBpbmRleCAwZWFh
MTAyNjdlYzNhLi41MDk0YzJhMGNjMTRiIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IEBAIC0xMzA3LDEzICsxMzA3LDE4IEBAIGJvb2wgaW50
ZWxfZHBfaGFzX2RzYyhjb25zdCBzdHJ1Y3QNCj4gaW50ZWxfY29ubmVjdG9yICpjb25uZWN0b3Ip
DQo+ID4gIAlyZXR1cm4gdHJ1ZTsNCj4gPiAgfQ0KPiA+DQo+ID4gLS8qIFRoZSBzeW1ib2wgYmFz
ZWQgdGltaW5nIGdlbmVyYXRvciBpcyB1c2VkIGZvciA4Yi8xMGIgTVNUIGFuZA0KPiA+IDEyOGIv
MTMyYiBTU1QvTVNUICovDQo+ID4gKy8qDQo+ID4gKyAqIFRoZSBzeW1ib2wgYmFzZWQgdGltaW5n
IGdlbmVyYXRvciBpcyB1c2VkIGZvciA4Yi8xMGIgTVNUIGFuZA0KPiA+ICsxMjhiLzEzMmINCj4g
PiArICogU1NUL01TVCwgdW5sZXNzIGRpc2FibGVkIGJ5IHRoZSBpOTE1X2RwX2Rpc2FibGVfc3lt
Ym9sX3RnDQo+ID4gK2Nvbm5lY3RvciBkZWJ1Z2ZzDQo+ID4gKyAqIGtub2IuDQo+ID4gKyAqLw0K
PiA+ICBib29sIGludGVsX2RwX3VzZV9zeW1ib2xfdGcoY29uc3Qgc3RydWN0IGludGVsX2Nvbm5l
Y3RvciAqY29ubmVjdG9yLA0KPiA+ICAJCQkgICAgYm9vbCBpc19tc3QsIGJvb2wgaXNfdWhicikN
Cj4gPiAgew0KPiA+ICAJc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9k
aXNwbGF5KGNvbm5lY3Rvcik7DQo+ID4NCj4gPiAtCXJldHVybiBIQVNfRFBfU1lNQk9MX1RHKGRp
c3BsYXkpICYmIChpc19tc3QgfHwgaXNfdWhicik7DQo+ID4gKwlyZXR1cm4gSEFTX0RQX1NZTUJP
TF9URyhkaXNwbGF5KSAmJiAhY29ubmVjdG9yLQ0KPiA+ZHAuZGlzYWJsZV9zeW1ib2xfdGcgJiYN
Cj4gPiArCQkoaXNfbXN0IHx8IGlzX3VoYnIpOw0KPiA+ICB9DQo+IA0KPiBbU2V2ZXJpdHk6IE1l
ZGl1bV0NCj4gQ2FuIHJlYWRpbmcgdGhlIGxpdmUgY29ubmVjdG9yLT5kcC5kaXNhYmxlX3N5bWJv
bF90ZyBoZXJlIG1pc2NvbXB1dGUgaW5pdGlhbA0KPiBEUCB0dW5uZWwgYmFuZHdpZHRoIGZvciBh
bHJlYWR5LWFjdGl2ZSBwaXBlcz8NCj4gDQpPaw0KDQo+IER1cmluZyB0dW5uZWwgZGV0ZWN0aW9u
IG9yIHN1c3BlbmQvcmVzdW1lLA0KPiBhbGxvY2F0ZV9pbml0aWFsX3R1bm5lbF9id19mb3JfcGlw
ZXMoKSBjYWxscw0KPiBpbnRlbF9kcF9jb25maWdfcmVxdWlyZWRfcmF0ZShpbnRlbF9kcC0+YXR0
YWNoZWRfY29ubmVjdG9yLCBjcnRjX3N0YXRlKSAtPg0KPiBpbnRlbF9kcF9zdHJlYW1fbGlua19y
ZXF1aXJlZCgpIC0+IGludGVsX2RwX3VzZV9zeW1ib2xfdGcoKSBpbnN0ZWFkIG9mDQo+IGNoZWNr
aW5nIGNydGNfc3RhdGUtPmRwX3N5bWJvbF90Zy5lbmFibGUuICBJZiBpOTE1X2RwX2Rpc2FibGVf
c3ltYm9sX3RnIGlzDQo+IHRvZ2dsZWQgb24gYW4gYWN0aXZlIGNvbm5lY3RvciBiZWZvcmUgYSBt
b2Rlc2V0LCBpbml0aWFsIHR1bm5lbCBiYW5kd2lkdGggaXMNCj4gdW5kZXItIG9yIG92ZXItYWxs
b2NhdGVkIHJlbGF0aXZlIHRvIHRoZSB0aW1pbmcgZ2VuZXJhdG9yIGN1cnJlbnRseSBydW5uaW5n
IGluDQo+IGhhcmR3YXJlLg0KPiANCj4gRm9yIE1TVCBzdHJlYW1zLCBhbGxvY2F0ZV9pbml0aWFs
X3R1bm5lbF9id19mb3JfcGlwZXMoKSBhbHNvIHBhc3NlcyB0aGUgcm9vdA0KPiBpbnRlbF9kcC0+
YXR0YWNoZWRfY29ubmVjdG9yIHJhdGhlciB0aGFuIHRoZSBNU1QgY29ubmVjdG9yLCBzbyBwZXIt
TVNULQ0KPiBjb25uZWN0b3IgaTkxNV9kcF9kaXNhYmxlX3N5bWJvbF90ZyBzZXR0aW5ncyBhcmUg
aWdub3JlZC4NCj4gDQo+IFtTZXZlcml0eTogSGlnaF0NCj4gQ2FuIGludGVsX2RwX3N0cmVhbV9s
aW5rX3JlcXVpcmVkKCkgZGVyZWZlcmVuY2UgYSBOVUxMIGludGVsX2RwIHdoZW4NCj4gY29tcHV0
aW5nIGluaXRpYWwgRFAgdHVubmVsIGJhbmR3aWR0aCBmb3IgYWN0aXZlIE1TVCBwaXBlcz8NCj4g
DQpPaw0KDQo+IGludGVsX2RwX2dldF9hY3RpdmVfcGlwZXMoKSBpbmNsdWRlcyBhY3RpdmUgTVNU
IHBpcGVzIHZpYQ0KPiBpbnRlbF9kcF9oYXNfY29ubmVjdG9yKCksIGFuZCBhbGxvY2F0ZV9pbml0
aWFsX3R1bm5lbF9id19mb3JfcGlwZXMoKSBwYXNzZXMNCj4gdGhlIHJvb3QgY29ubmVjdG9yIGlu
dGVsX2RwLT5hdHRhY2hlZF9jb25uZWN0b3IgKHdoZXJlIGNvbm5lY3Rvci0+bXN0LmRwIGlzDQo+
IGFsd2F5cyBOVUxMKSB0byBpbnRlbF9kcF9jb25maWdfcmVxdWlyZWRfcmF0ZSgpLiAgRm9yIGFu
IGFjdGl2ZSBNU1QgcGlwZSwNCj4gaXNfbXN0IGlzIHRydWU6DQo+IA0KPiBkcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmM6aW50ZWxfZHBfc3RyZWFtX2xpbmtfcmVxdWlyZWQo
KSB7DQo+ICAgICAuLi4NCj4gCXN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAgPSBpc19tc3QgPyBj
b25uZWN0b3ItPm1zdC5kcCA6DQo+IAkJCQkJICAgICBpbnRlbF9hdHRhY2hlZF9kcChjb25uZWN0
b3IpOw0KPiAgICAgLi4uDQo+IAlpZiAoIWludGVsX2RwX3VzZV9zeW1ib2xfdGcoY29ubmVjdG9y
LCBpc19tc3QsIGlzX3VoYnIpKQ0KPiAJCXJldHVybiBpbnRlbF9kcF9saW5rX3JlcXVpcmVkKC4u
Lik7DQo+IA0KPiAJcmV0ID0gaW50ZWxfZHBfc3ltYm9sX3RnX2J3X3BhcmFtcyhpbnRlbF9kcCwg
Li4uKTsNCj4gICAgIC4uLg0KPiB9DQo+IA0KPiBPbiBESVNQTEFZX1ZFUiA+PSAzNSB3aXRoIHRo
ZSBkZWZhdWx0IGRpc2FibGVfc3ltYm9sX3RnID09IGZhbHNlLA0KPiBpbnRlbF9kcF91c2Vfc3lt
Ym9sX3RnKCkgcmV0dXJucyB0cnVlIGFuZCBwYXNzZXMgTlVMTCBpbnRvDQo+IGludGVsX2RwX3N5
bWJvbF90Z19id19wYXJhbXMoKSAtPiBpbnRlbF9kcF9zeW1ib2xfdGdfc3NjX2FsbG93ZWQoTlVM
TCksDQo+IGNhdXNpbmcgYSBOVUxMIHBvaW50ZXIgZGVyZWZlcmVuY2UgY3Jhc2ggZHVyaW5nIHR1
bm5lbCBkZXRlY3Rpb24gb3IgcmVjcmVhdGlvbi4NCj4gDQo+IC0tDQo+IFNhc2hpa28gQUkgcmV2
aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyNC12bGstNjQwMzYt
ZHAtDQo+IHN5bWJvbC10Zy12OC0wLWMxOTMxNzNjNjIxNUBpbnRlbC5jb20/cGFydD0xOQ0K
