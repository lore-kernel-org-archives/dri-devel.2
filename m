Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830FD606A32F
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OB4afuVB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E1EF210EE11;
	Thu, 17 Dec 2026 10:07:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BD8B10EDE8;
 Thu, 17 Dec 2026 10:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797502045; x=1829038045;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=K+QiwQ9T0z93DsKFpurow6Po0LD8VX/fSl7hWUWtueY=;
 b=OB4afuVB6YzTNNsWDPGDaTATFXd+/eiRmy1d9KSf2hsOlZt7bj+slmAD
 KnRHE3PEVVbcG0H44BxF8fgiURVdZ0VOvhWdhFEefCbxcYd9DE1y/UkP9
 30AwQfrvo3K7OBKZUkbY9qMcHmELGU+IJoABR08iI5Q42xfTJfslj6ZDB
 A3kkJ8WUUrQsFY1WJDx+u2D+JX4nXZxslSB5jIEkChpCbfWABP3bMdRxs
 ShVqs6ubtGI7MGB3kM77SQSGW87OpJLIdKnmJtwFTO4uQjVQLssPBLClm
 quEzuBYq11/IZGwCjsHpWNqxY1RZVrA2NFI/yWUhzkzNzya6axAkzWKt6 g==;
X-CSE-ConnectionGUID: p6tjiWquSRSs+HieJeMVsA==
X-CSE-MsgGUID: SQ43CmyyRvuJk1xfxLSAXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6755840"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6755840"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:07:23 -0800
X-CSE-ConnectionGUID: 44mGIKK9SjKwYZ5l2Uxh8g==
X-CSE-MsgGUID: feLhGGPCSQ6V9qjvbFjcbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19285200"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 02:07:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:07:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 02:07:21 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.5) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 02:07:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gb5fLTz+tga+910/hFX64pB3yUFHhyIW57rslU5VD/iKhypJD1ZPdtxAqluJDpLMD8m8kq4ICPPoXCskZMixs1za0/+wQyImkEyumRcMr+BgYDzEXqnmhiJsLOIYLGJQaRL/kxeDHA/yKPrGKcuN6o0A2HBZWk0FAYSijG3RseYqcMuEpH0xxrwxPWE7jm9lCjvvyk1KY2aqp+cjtvkyZVQBu3bt0VRoQHRap5t/IPpkPheoIx2BBGitNJ7b2Km8b1f4ldZeW3IjN7qGUTnsmRdIrg5mpi0rXPWeZ2wlPRsDWsqR69Jxnd67rAxbkt8ughH7LmQ6F069kq8rMsrcFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K+QiwQ9T0z93DsKFpurow6Po0LD8VX/fSl7hWUWtueY=;
 b=COVmio9uR6QW3PM/hBh8SJtPDWTbGp9ZgO6rmqxJFjpx7WyMr7OmRMxNgq3CYR+TsPlOyljARkRfkR5sFMTDcJqB6i9ffop7M3c+rDA9T8NuFAydWd1ATXCFIOPtRWaQYWPhR6go3IY+ZBivgdPIAkl97nz6qIkuUclXFbEAJWib2VJn7vpr5PxNgezglwKa/FENFVdilRYrLlsihvz0Mnm2DJ5MlskCQfAFOodlbzMWj++kyZlGBFtjVuYLRMD+xCnO6f1atSPBWRBZ12ySAE9WGnN2hW7vxKUxQniS8AM1FbqA15cYjxVJSqc/BFFG4qQQ1x5ZdG/5gv9CsZYgZg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by DS2PR11MB913874.namprd11.prod.outlook.com (2603:10b6:8:405::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 10:07:16 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 10:07:16 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
CC: "Shankar, Uma" <uma.shankar@intel.com>
Subject: RE: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Topic: [PATCH 2/2] drm/i915/dp: Add UHBR13.5 to the source rates on
 display version 30+
Thread-Index: AQHdjeEk5FW3Dfw5ukW+KbCWdYRF97dg6K2AgAAYEpA=
Date: Thu, 17 Dec 2026 10:07:15 +0000
Message-ID: <SJ0PR11MB503941EBF649AAC253A06E4DBA5D2@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261217-uhbr13-v1-0-d8998fc6717d@intel.com>
 <20261217-uhbr13-v1-2-d8998fc6717d@intel.com>
 <DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@DS4PPFE901A304F.namprd11.prod.outlook.com>
In-Reply-To: <DS4PPFE901A304FA3BA7439BF2C2091C3E1E35D2@DS4PPFE901A304F.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|DS2PR11MB913874:EE_
x-ms-office365-filtering-correlation-id: a13f4fdb-3c5a-4cf6-a78e-08df5c258750
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|4143699003|38070700021|22082099003|18002099003|261022115727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: R6ws53tXgEkA4jmrFQlu/e+IiRMDxIbGzpr/e39dbBO5dD7RJuFMBjKlmyciCV3q+vElB8gtF/UlnHG29vF4ufZA8vYZ26WaTjIq+T8i5myb+D/0155CvmOW5n9aj3l9sBhFGGtHSJXzW77q9/1435IyGKL5s5+mn9LsEGHTQSEevK5v8l/ObzS8kj5ex9O28gvll5zIwb9LWMIZzh6MIkYO+/q5pRWrMzo+LHTEQxWu45o5Xv26G+V2t5L91FvZ3dSwPeVdtABKEwokLZyrvurtEAxvO1tXdWyyhWdG7nhduvvTOKbEbNoeJMp+x3wTmZphvD082sKc6KJ4VDLv19+PAq9lEi4ezdLatm1Lv7/D8emqHGT3UF0HVSSQwNT2ghXBnIuAV8uAyAv/SOVb2EI3whA7e8UdwuIZTfkpmfx3vMWGRHF1hUVUMudkKki74/TjW2tQ1SEgQYmD13iHFkZYset8zGg+hiE1oLxWIaaEAWhdmKEUUwLGMcLyJmLdbBkCpORecJQJykV2BNLHTN9CGjQF771oJ+RNRyPcSQ2YmwkZb5ckfzeyZ3G0cqhu5NVAG2WGzUUMlsi6YV0dyF7HpDJ4U1RKk+GmTC+DPb5SLPgVw+lVpJKxZsFEhQnrg/+MOMQaQQu/u+anxUw0AcoiJJryKdXTsahkNolaFaClNjiE8wSgvVyNnd8VrNnHKLKJf9EobUvPr2J47uekfzFfAo8TQg8OuLZzXfi0VoE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003)(261022115727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SVZKa09vd2lpWVdNMTFzSUJUK3FuTkt0WVBlZElpdVZUR0Y3aE9GNXVaempK?=
 =?utf-8?B?dG9VVHpPSC9aWXpWczZUZjdXd25ONVVrSG4xRUNJWDEwSzhRR3F4WnZIdnlm?=
 =?utf-8?B?QmtCS2VSZFhVd3hHTk1kMzh2TU5ITzgxZmlCSDExWmRiYjJ6ZXFpcnI3dnht?=
 =?utf-8?B?R2dvVWRKdG53NHp1ajlCSVg4UmNmQzhQTFV0NExRV0xzcG80MDZORDlqWS9p?=
 =?utf-8?B?OVNiTnZjeDhhQ1cwQ3NYZDVZUE1Bei9GTXd1dTJQK2lhc0VtSmJBOVVEVVpH?=
 =?utf-8?B?eWc2MktIWGdGOHlHdjl2TjIwRk1RUE53Ti81a0tXaU54MVlhS1VNQWJsbUd1?=
 =?utf-8?B?TzZiaVFWaHM4djVtWUVEU0JGd2VyWlhTZCt3ZlJNQjRDTG9PNFpma3RKWkZ5?=
 =?utf-8?B?cStFNDRvcEp4a2NoT2ljOU05RmxCa3czMU5rMGhhY3B1ZjdlZHNTRE82QkZ6?=
 =?utf-8?B?dk5QcURXaU1PSCtaTC9mclVGcmc1SjhKNVVsOVRudThtbjZ1aHNENmR4UUdp?=
 =?utf-8?B?S1VFWkhQbVhmUVFwQ0hhSUtnQ0szZVd5VFhSd3d0Zmw4eWZnMGhCMnF6VFdF?=
 =?utf-8?B?SUIxN3A0T0RkaStHWHU0K25hOHpuR2xyMEhDbEd0eUEySTlGc2w1R2RoZlN6?=
 =?utf-8?B?NjZhajFnV3dNYXk4YjVCOENrQXNxWFJHa3VzVCtmR3Q0UlhjZkw5V1NYVE9y?=
 =?utf-8?B?L0duVmNsVUhnUFFNM3BFcFFpVS9aN0tyKzM5SGlJS1RFQlg4eEtFSGI5eS9w?=
 =?utf-8?B?SEFRcEt3SEUybEtOQ0p2SXJydGZrRldoNUNQbVAyVzhidFBzQ2s0RWZRTHlG?=
 =?utf-8?B?RUJwZmN5YWt0UTMvQ2J3ZUloSjlIZ05ZZkRYa0pLSUtTdUVIZjgzY1Rad3JQ?=
 =?utf-8?B?SjF6L0dCQ1lwQ2lUbXBZWnE1S096czF1aFNweHdJbFlwbjFITEhhRWR0Q1E1?=
 =?utf-8?B?UjZpbTNOWnVSZFhLaVByMVdvMDF5TXFkendjeTF5ZmpuWXQwaHpPWE5rTTZ0?=
 =?utf-8?B?K3RxbXVmMk1MY0dxTkMyUndCUzJGRHZ2MlBDM3oxOTZ6QTNrcHBhMTFPcWJu?=
 =?utf-8?B?Rnh4M2JDYmlVbzJGWnp5bFQvREVBcnU2UXJIVjJOeHFZTFgzNnVJTjF2dkRT?=
 =?utf-8?B?RklyU0pMNGRZYml6bVBDa0c2aEQ4L3NPWnZBTUI0aGZHRVZ3SEtEVjdmN3hi?=
 =?utf-8?B?VDF0ZFpRSzM3Y200bnFvOU5kd1I3WTY3NW1kQmNreFVuYUdVQUN5UnVxQVVQ?=
 =?utf-8?B?MWpNdXZnQ0cxNzRId1pnNDFFclpVVXZjam1ldnpGOFJ0VWRLVXVObG9sOVpp?=
 =?utf-8?B?MGZBMGJUNmxsUUFTVmhTNWhBSHBTU1dVRjVURmRYc0RGTjdPU1RlTWFRRUxq?=
 =?utf-8?B?a0swNFpka3B0eFAzUEE4VzN4UEROc2JUSmZUaW53cW1SZEhZREtGZDlWN2dK?=
 =?utf-8?B?UjNaeDZ1cUxnbTFRTEhxOWxHdU84c2N5YkFyeGVOYXlQL1llS1M0WGpaWUNH?=
 =?utf-8?B?S2ZDVXBzYVZLbGI3Nis0cXRYajBlQXlLaVNOYzBBSWNMcU5zMDlpN3pFa3J6?=
 =?utf-8?B?VStjaGtwWG00OVM5aHc4UXBqdHk1djNVRXRhSU9YSVZ5aktxMXhIUGlJTzRQ?=
 =?utf-8?B?VXR2K0hLelNic3cxdlU2R1l1b0hFLy9iR0ZzSTdBQlJ4bGRFMitWeFh0bXNr?=
 =?utf-8?B?Q2VhVzhRU0c5WnhUcFdkSVdOdmhSU3hCckowTWVIRGdxV3hoNHA1TUFobUJT?=
 =?utf-8?B?aTR3N0V5eVgzV1Y4Ti9JcHpVTFZkcmRSU1MwVFlMZktGbE9DcVI2RnQvdzlZ?=
 =?utf-8?B?Zy9DQll3cmh1NjZwV1ZBbHluWklPc25aS2RsVjRlNmRNNFhwTlBzbzNZOHpZ?=
 =?utf-8?B?OW1nSlZ5L0NUUTNVWkJhNitLNThkalZQT05tMVllTHpGWGR6RnR4QUh5a0xH?=
 =?utf-8?B?MlY5UFRydVBmT0FhL0NTWFFCUldEeXpFajlnZWlmTmVWdzdTMlhuanYyaVAr?=
 =?utf-8?B?MUtpckRnSXJWUHlUZ0UxSld6a09UVnBDOVlyR2drMjd4cER5b1hmVU16aVVj?=
 =?utf-8?B?c0VlNzA5bzVRcE9ybHp1YTRlaHJBZXIvQ0pWYlR2L0pIalpQQTRtZVNuRktB?=
 =?utf-8?B?SFM2aG5OQk9Hbnp2YngxdWZVR3pQM1k0bEdESDJrdkhQUm1JL2JQSnBMRVJH?=
 =?utf-8?B?UXhveGttMU5ibzRkeWVwUC9pdXpmS2JEU2I1a2dEQ1V5TlBadll3TWFSdkNk?=
 =?utf-8?B?Vk5ETDJVMjdoMUF2NWUyUkR1Y2JyWXBDRUZ5NTFtU0J6VEl0V0x5NlJ3L2hU?=
 =?utf-8?B?VEozWGpqK3JrU1g3aEpIYjl3RDlnNTlwTUJucTJOWUQyUkpMVXN1dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: BXz5bdbH3WLh0KHNaF+w8b/XOq9lRzIhwdK1Q2jWH+tJMuncujmvonGFihEhrCCps4ObeDyPD02ukgFlfKqnk20MMSFHjNyKp1UnxslVwVEK/R38dQnum4Xi+FZJD7ku9CMnMYeu3eFy851GQQTFbKJMgKpbk3jI/4dC3NNY2VnKL6whenhmvoNasRQN+0TrBIXLv6wVG2RS0BqWmpkb3M3j+0di23zxcrZ0JP1tGSup652MC1au4cadD4X/f3cAI8L9yvhLvXRCN/zpzIy+ICAvDebkgYBTs7bU0fgIcBP24EuXIeKdXprwNDJS0tlwZVp3KwJ63QxkuCNCYJ792g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a13f4fdb-3c5a-4cf6-a78e-08df5c258750
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 10:07:15.9742 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vRhoVzw3jzTKtsw4Qvl4PFE+MgttbbwRXIAOXmvfUWXc3sPpchPrlA1znHAo8fQ8Yc01WEsQ/U3VF9aS/xH4QA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB913874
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogS2FuZHBhbCwgU3VyYWog
PHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiBTZW50OiBUaHVyc2RheSwgRGVjZW1iZXIgMTcs
IDIwMjYgMjoxMCBQTQ0KPiBUbzogTXVydGh5LCBBcnVuIFIgPGFydW4uci5tdXJ0aHlAaW50ZWwu
Y29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsNCj4gaW50ZWwteGVAbGlzdHMu
ZnJlZWRlc2t0b3Aub3JnOyBkcmktZGV2ZWxAbGlzdHMuZnJlZWRlc2t0b3Aub3JnDQo+IENjOiBT
aGFua2FyLCBVbWEgPHVtYS5zaGFua2FyQGludGVsLmNvbT4NCj4gU3ViamVjdDogUkU6IFtQQVRD
SCAyLzJdIGRybS9pOTE1L2RwOiBBZGQgVUhCUjEzLjUgdG8gdGhlIHNvdXJjZSByYXRlcyBvbg0K
PiBkaXNwbGF5IHZlcnNpb24gMzArDQo+IA0KPiANCj4gDQo+ID4gLS0tLS1PcmlnaW5hbCBNZXNz
YWdlLS0tLS0NCj4gPiBGcm9tOiBNdXJ0aHksIEFydW4gUiA8YXJ1bi5yLm11cnRoeUBpbnRlbC5j
b20+DQo+ID4gU2VudDogMTcgRGVjZW1iZXIgMjAyNiAxMDowOA0KPiA+IFRvOiBpbnRlbC1nZnhA
bGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7DQo+
ID4gZHJpLSBkZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gPiBDYzogU2hhbmthciwgVW1h
IDx1bWEuc2hhbmthckBpbnRlbC5jb20+OyBLYW5kcGFsLCBTdXJhag0KPiA+IDxzdXJhai5rYW5k
cGFsQGludGVsLmNvbT47IE11cnRoeSwgQXJ1biBSIDxhcnVuLnIubXVydGh5QGludGVsLmNvbT4N
Cj4gPiBTdWJqZWN0OiBbUEFUQ0ggMi8yXSBkcm0vaTkxNS9kcDogQWRkIFVIQlIxMy41IHRvIHRo
ZSBzb3VyY2UgcmF0ZXMgb24NCj4gPiBkaXNwbGF5IHZlcnNpb24gMzArDQo+ID4NCj4gPiBUaGUg
QzIwIFBMTCB0YWJsZXMgdXNlZCBmcm9tIGRpc3BsYXkgdmVyc2lvbiAzMCBvbndhcmRzLCBhbmQg
dGhlIExUDQo+ID4gUEhZIHRhYmxlcyBvbiB0b3Agb2YgdGhlbSwgYWxyZWFkeSBoYXZlIFVIQlIx
My41IGVudHJpZXMsIGJ1dCB0aGUNCj4gPiBzb3VyY2UgcmF0ZSBhcnJheSBzaGFyZWQgd2l0aCBN
VEwgbmV2ZXIgbGlzdHMgMTM1MDAwMCwgc28gdGhlIHJhdGUgY2FuJ3QgYmUNCj4gdXNlZC4NCj4g
Pg0KPiA+IEFkZCBhIHNvdXJjZSByYXRlIGFycmF5IGluY2x1ZGluZyBVSEJSMTMuNSBmb3IgZGlz
cGxheSB2ZXJzaW9uIDMwKy4NCj4gPiBUaGUgZXhpc3RpbmcgcGVyIFBIWSBhbmQgVkJUIG1heCBy
YXRlIGxpbWl0cyBzdGlsbCBhcHBseS4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IEFydW4gUiBN
dXJ0aHkgPGFydW4uci5tdXJ0aHlAaW50ZWwuY29tPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMgfCAxMCArKysrKysrKystDQo+ID4gIDEgZmls
ZSBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkNCj4gPg0KPiA+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBiL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiA+IGluZGV4DQo+ID4NCj4g
ZDdhNzQzNTg2NmE4MmJmYjZjNjU1OTA3YzUyM2FjYWZmM2JmOGJjMy4uNjA3ODRhZTViODQ2OGU2
NzZmMmE4MTFmZjYNCj4gPiA1OWU2OWRhMmU2OWJlYyAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gPiBAQCAtNTc4LDYgKzU3OCwxMCBAQCBpbnRl
bF9kcF9zZXRfc291cmNlX3JhdGVzKHN0cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHApDQo+ID4gIAkJ
MTYyMDAwLCAyMTYwMDAsIDI0MzAwMCwgMjcwMDAwLCAzMjQwMDAsIDQzMjAwMCwgNTQwMDAwLA0K
PiA2NzUwMDAsDQo+ID4gIAkJODEwMDAwLAkxMDAwMDAwLCAyMDAwMDAwLA0KPiA+ICAJfTsNCj4g
PiArCXN0YXRpYyBjb25zdCBpbnQgcHRsX3JhdGVzW10gPSB7DQo+ID4gKwkJMTYyMDAwLCAyMTYw
MDAsIDI0MzAwMCwgMjcwMDAwLCAzMjQwMDAsIDQzMjAwMCwgNTQwMDAwLA0KPiA+IDY3NTAwMCwN
Cj4gPiArCQk4MTAwMDAsCTEwMDAwMDAsIDEzNTAwMDAsIDIwMDAwMDAsDQo+ID4gKwl9Ow0KPiAN
Cj4gTWF5YmUgeGUzcF9yYXRlcw0KPiANCkRvbmUhDQoNCj4gDQo+ID4gIAlzdGF0aWMgY29uc3Qg
aW50IGljbF9yYXRlc1tdID0gew0KPiA+ICAJCTE2MjAwMCwgMjE2MDAwLCAyNzAwMDAsIDMyNDAw
MCwgNDMyMDAwLCA1NDAwMDAsIDY0ODAwMCwNCj4gODEwMDAwLA0KPiA+ICAJCTEwMDAwMDAsIDEz
NTAwMDAsDQo+ID4gQEAgLTYwMiw3ICs2MDYsMTEgQEAgaW50ZWxfZHBfc2V0X3NvdXJjZV9yYXRl
cyhzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwKQ0KPiA+ICAJZHJtX1dBUk5fT04oZGlzcGxheS0+
ZHJtLA0KPiA+ICAJCSAgICBpbnRlbF9kcC0+c291cmNlX3JhdGVzIHx8IGludGVsX2RwLT5udW1f
c291cmNlX3JhdGVzKTsNCj4gPg0KPiA+IC0JaWYgKERJU1BMQVlfVkVSKGRpc3BsYXkpID49IDE0
KSB7DQo+ID4gKwlpZiAoRElTUExBWV9WRVIoZGlzcGxheSkgPj0gMzApIHsNCj4gDQo+ID49IDM1
DQo+IA0KPiBBbHNvIFRoaXMgbWFrZXMgMTM1MDAwMCBzZWxlY3RhYmxlIHdoaWxlIGEgVHlwZS1D
IHBvcnQgaXMgaW4gVEJULWFsdCBtb2RlLCBidXQNCj4gTlZMIGhhcyBubyBUQlQgY2xvY2sgZm9y
IGl0LiBUaGUgUE9SVF9DTE9DS19DVEwgRERJIENsb2NrIFNlbGVjdCBmaWVsZCBoYXMgVEJUDQo+
IDMxMi41IE1IeiAoVUhCUjEwKSBhbmQgVEJUIDYyNSBNSHogKFVIQlIyMCkuDQo+IA0KPiBUaGlz
IHdpbGwgZW5kIHVwIHRocm93aW5nIFdBUk5TIHRoZXJlIHBsZWFzZSBoYW5kbGUgdGhhdCB0aGVy
ZS4NCj4gTWF5YmUgbGlrZSB0aGlzIEluIGZ1bmN0aW9uIGludGVyc2VjdF9yYXRlcygpDQo+IA0K
PiBpZiAocmF0ZSA9PSAxMzUwMDAwICYmDQo+ICAgICAgaW50ZWxfdGNfcG9ydF9pbl90YnRfYWx0
X21vZGUoZGlnX3BvcnQpICYmDQo+ICAgICAgRElTUExBWV9WRVIgKGRpc3BsYXkpIDwgMzUpDQo+
IA0KPiBBbHNvLA0KPiAgVENTU19ERElfU1RBVFVTIGJpdCAyOSB3YXMgYWRkZWQgaW4gcmVnYXJk
cyB0byB0aGlzIHdvcmsgLCAiQ2FibGUgVUhCUjEzNSIsDQo+IHdoaWNoIHRlbGxzIHdoZXRoZXIg
dGhlIFR5cGUtQyBjYWJsZSBzdXBwb3J0cyBVSEJSMTMuNS4gSXQgaXMgdGhlIG9ubHkgcmVnaXN0
ZXINCj4gY2hhbmdlIGluIHRoYXQgRENOLCBhbmQgdGhlIGRyaXZlciBkb2Vzbid0IHJlYWQgaXQg
eWV0LiBJbiBEUC1hbHQgbW9kZSwNCj4gMTMuNSBzaG91bGQgb25seSBiZSBhbGxvd2VkIHdoZW4g
dGhlIGNhYmxlIHJlcG9ydHMgc3VwcG9ydC4gUGxlYXNlIGFkZCB0aGUNCj4gZGVmaW5lIGFuZCBm
aWx0ZXIgb24gaXQgYWxvbmdzaWRlIHRoZSBUQlQgY2hlY2sgYWJvdmUuDQo+IA0KPiANCldpbGwg
dGFrZSBjYXJlIG9mIHRoaXMgYXMgcGFydCBvZiBzYXNoaWtvIGNvbW1lbnRzLg0KDQpUaGFua3Mg
YW5kIFJlZ2FyZHMsDQpBcnVuIFIgTXVydGh5DQotLS0tLS0tLS0tLS0tLS0tLS0tLQ0KDQo+IFJl
Z2FyZHMsDQo+IFN1cmFqIEthbmRwYWwNCj4gDQo+IA0KPiANCj4gPiArCQlzb3VyY2VfcmF0ZXMg
PSBwdGxfcmF0ZXM7DQo+ID4gKwkJc2l6ZSA9IEFSUkFZX1NJWkUocHRsX3JhdGVzKTsNCj4gPiAr
CQltYXhfcmF0ZSA9IG10bF9tYXhfc291cmNlX3JhdGUoaW50ZWxfZHApOw0KPiA+ICsJfSBlbHNl
IGlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA+PSAxNCkgew0KPiA+ICAJCWlmIChkaXNwbGF5LT5w
bGF0Zm9ybS5iYXR0bGVtYWdlKSB7DQo+ID4gIAkJCXNvdXJjZV9yYXRlcyA9IGJtZ19yYXRlczsN
Cj4gPiAgCQkJc2l6ZSA9IEFSUkFZX1NJWkUoYm1nX3JhdGVzKTsNCj4gPg0KPiA+IC0tDQo+ID4g
Mi4yNS4xDQoNCg==
