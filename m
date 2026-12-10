Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F37606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gYpbjktY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 054DA10EDD4;
	Thu, 10 Dec 2026 21:26:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9355910EDB0;
 Thu, 10 Dec 2026 21:25:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796937954; x=1828473954;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=pT5tRUAuI2iDi2LaHDXHowmeuacQuuQd0cozBKf8xSI=;
 b=gYpbjktYr5zu+xmru5vXKVqN9xCPu/tlgLETqBgDdorxArLUgVJLyAJQ
 BdZmdh/KGJfMTv2K+LUZRyklvCylTZpIirRCk/g035hl1Ck8d2+6AHkNu
 Fdsr7JVGinz3NrZFavVyy/6mianJMpZdLkkbxRmoAsLG8mCOQDIrwH857
 22cK2Xhv6O4eeBrH96sCZYOIIQ5FCy+W7/DQHyiA5WnGEBv6WeXfBM5zq
 C1DJyIqrSb5Uqe15vO1BdjAz+8EqhyCP/+L/tuDYHAxOunkIk66TbXgGk
 1T0QRqgf/ynZpLH78/sVSNUU+AHXAPfYIbjrxqrCVCpQ4jGNlCQ1R8Fot A==;
X-CSE-ConnectionGUID: RLpQ1HInSGODxZNdA/AjtA==
X-CSE-MsgGUID: fU9QYbNiTNiwFNpVfPQTjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5999757"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5999757"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 13:25:54 -0800
X-CSE-ConnectionGUID: ztM/MXRPTYKFUE9g+8LeoQ==
X-CSE-MsgGUID: dpzyY439S7KchpECpYTrGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15492931"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 13:25:53 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 13:25:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 13:25:52 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 13:25:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iRPvHBmM5PJgnf+eL4OjgcmWLwHqFiPyF+3vU/Q5h728K/fxBmedBblE+AfVEF5DwMCY6dc955I4Oqbkw+EUfFL9rO2qoxtkOz7li7kSk7fOIhR1rDm1rVcl6Rv+JUYauUiVJLhcx7qZ+LwQ+u4CJNGnk+DKhk6ZffFxGqgaPhJmMiiKBlWbPPUfdoWlNpiHF0JgeM52JA+pZS6L4ZbUZo8J7dNR2lB2YKYFOhtDSZ4yDKDfZ7GEIGs/XJlAuJd8YszMUDlLQ8ymM3QkRiAZQKcORlp6YzZNlO6sxgB5nb3jsft9iPf1fOgHrY395tguzN+BLRgBCJJQW0/pLw1Liw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TDZNdbjS0JNmRdUPRzGO3SeHtKGzBkrUsP6g1ucQaRw=;
 b=e5kY2n9qxNrHN6MC4vqVzbpz4gxAkd6tTWch4HIuuC/1AeQ12ycKlVEJUmQEuG8V3n9nRRknol+HcrSN+Gzw8c+i5Iv0fJiKmWfDHcQT682iAWqGDctxFzA/L4cV3PGUSmQAnw5qnxaLS97h0PvRqI3iFi9+AWwwamksGC8VcWlT8aJBk+0iCm8pcSvDYyG1uH3fa2H77L+gG8dEZyGhKUBYdaQCVIVtdobB9OdBkvYMFBVyiqRfrDHF7bcHoPsx6VcG8Aaa9Z+IEOkP3Vw91JeDYjwxgR2QvYFmoAwsEyycNAmefTKVkpFqSnA9FDjtUkUdE/VLZ06J5CSx9aV8Og==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CH9PR11MB944095.namprd11.prod.outlook.com (2603:10b6:610:338::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 21:25:50 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 21:25:50 +0000
Date: Thu, 10 Dec 2026 16:25:47 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Souza, Jose" <jose.souza@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "Landwerlin, Lionel G" <lionel.g.landwerlin@intel.com>, "Palli, Tapani"
 <tapani.palli@intel.com>
Subject: Re: [PATCH 0/3] drm/xe: Add query for the applied workarounds
Message-ID: <axsY2zeyAmv08B0S@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
 <0038755e61fc082fcbe6fcf88e39bd112265e6cd.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0038755e61fc082fcbe6fcf88e39bd112265e6cd.camel@intel.com>
X-ClientProxiedBy: BY1P220CA0007.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59d::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CH9PR11MB944095:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b00e6a8-ec6a-4dd9-12b3-08df5704298f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|5023799004|4143699003|22082099003|18002099003|13003099007|261022105027099003|261028144727099003|10067099003|260925021311599003|260925021911599003|260925022911599003|56012099006|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: 7T3YkZWFjUFO5OqgWLx2TpUYi+Jq2XZNtJyywH/fT+8ae/V/Mo4TsfzI27oyD2PUmjMLdiUPsplNEetAkc+VMqmNVjjF9MMPeHBOTHJ3VRm4baY/D+TQ40j1iFlhvzp2zG0H2nOc/EHLZ73e4/6H/RJAoTQcg2u8Ol8JdsGkYJov7YAAdhMEU7kDew9GGN3liXpepqZZLOTafBfCrMjJrVGnOO2HUbZtIaJEVaLPkG/JOsKPa7YJW6sqFeyhAVVAMNE1fDFrcsnwz9KsOWOUEcjwF3iBQJwZWwKwojgFnvjNxWl7RaqWpUfkN+hI4hBOPSIzOSzD+RHz3TWPqa1/ug+9vYjTliTVih4XgxDC7rTuepfyglb6nrj0NO5Tyd1uc6xXYXSg2DKoEBUCGLM3a5x30gvHHIwfrAYfaKEOG0cbA0+GeE5nY3gy+8zEcPlIw/uf7OtG8WcqEoanpfp/lPNFzpMIJ9vh7gIoiYrHcRCRkrIaXijGf0WzZtfif/uJBe4xYNC3LTN0OtH78BBENTJHhHQfNkuaIfL+xohjp/D8wFrFCh5xC0th7p0w3lemJixk3dY3SwA+qN0sw79mSTfQxcLAWvTn78zI8IQJP4QlDmoTlpAeogoglwR0Mxc6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(13003099007)(261022105027099003)(261028144727099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+4KneFqit7fYq+lexCD/J8GtnnMEbDWqYZWNi6GEKmchskAgnITbjPC6w8?=
 =?iso-8859-1?Q?MrauOfaC1SC02cpAeQw65+Ur3si2f3/444sr3Ar27JN8hXf3XANCA0eqo/?=
 =?iso-8859-1?Q?crfKsj9gKVtyAVO7D3Ch+zydtlmHmWTQAlJhrO/LHFjirzizwXmwreF3s3?=
 =?iso-8859-1?Q?ZrJ4WkDMPu3MCKZMl/um+RyIIGgg0iuG75cI52O9m0iUEpfwaqqwgn6h7z?=
 =?iso-8859-1?Q?BJz/GWp7PnbXY8CBH+c5oBAo70u17b35hugLj+moy2+iKLek4L0kN+PwjQ?=
 =?iso-8859-1?Q?aFDl+Mhg2AfnkYOqu6QWHDdxx3JZ5xNh4CIBSDQVypGrKbRiAPc522E6wp?=
 =?iso-8859-1?Q?n89W8Iz2hAJaB0CfgOyQ/s3IbJ2hwVCoMRYEVS8Eey0oOgZMMdx7hEGPF5?=
 =?iso-8859-1?Q?uJa2JfBsSWKe+tTpYJZzA0JLitn6gxYRohL12NLfEaMGeYLTwA7mSApM4S?=
 =?iso-8859-1?Q?SI4WerAUsaL+BJCTdAOPbpfQrg6+hzGMFJmi3d5b33dfHssy0YcL9rYjtf?=
 =?iso-8859-1?Q?8EczhCi8b+fA49Vi67/3Uwqpe4k4WhGQX+Yl7v8qTHT6wJQd1PHisMdWTS?=
 =?iso-8859-1?Q?WzWnxJ2xLitoN9ufd/sE3K9UFdWh+UBRqJ2EqlCARCnwflDRhePeX1lTy3?=
 =?iso-8859-1?Q?GOu5eje9G+VKwKjSfIVIuLB+ee1zUcTx3bI1WwASPGor/G3RPggs1xIx6o?=
 =?iso-8859-1?Q?zMFjET6DYuZSS4AgyYLh2dEm7vrC2vtBpYulohvpJhxcZlr8OQ/Qos28u3?=
 =?iso-8859-1?Q?RFl2/Dqlj0gSKDpTG/w8fJVudBMhwhpCtUK3PXTd88mgeAUPhkB5MklSSd?=
 =?iso-8859-1?Q?TYqA+i0UwgfX0aqZewUvR9SVpSzvrZyw00cByor0T+qwXSNdXw0DnDyp+U?=
 =?iso-8859-1?Q?GZP57j68t7UfnW2g0fBZWCS9+zXcHJhcxdN8dXua5C1mP8SHKBT2CnYYil?=
 =?iso-8859-1?Q?W3K+et+4fdbFR7AhJG5fnZLU4Q4kM6eSWtT3EVhtVZnCzaGoKSGvIjsrxP?=
 =?iso-8859-1?Q?AuEu+XrIvmt0YeDECgPTRpfKj8B46yeZ3VCtJnPAQJ1VS83IIyDIDoE3U8?=
 =?iso-8859-1?Q?cfnWavEm96aMVQVrNejVRCAJ6WXqPkT8MuuibufgsaHkxmHdFXFYjWpVQE?=
 =?iso-8859-1?Q?9VC2RKuGhNJreYGrHOYsNkZWNG2WBSC2/U+rIX1rBJbfYVFxEd8eTowPc6?=
 =?iso-8859-1?Q?SemGW2uZRz7WGSPuZJECxFAsrn39qgS32NJJXZUHythS0Wad2ZJDAwqoWk?=
 =?iso-8859-1?Q?mnAPh7hY2akp4Oo8Rt7eh4a21wfOxwpN5i3LLGP+tUH7IGpY6A058OeW1A?=
 =?iso-8859-1?Q?bjDnP7MqeMIXLvySOJ+7g6ET6NYQ3IOzUWPNEfWvMEfKIGD/U6qJgx3sQ6?=
 =?iso-8859-1?Q?/QLro4oivzUjZg3V1VBCRacHN8xbZ4SNqBjU+OuD1Eu8OOZYNz4MN4pfUT?=
 =?iso-8859-1?Q?P6XlgzxixQhbc0e1hAFX9cWW6U9320mGvZVsty+tSgDKyISzN5eHIll3MK?=
 =?iso-8859-1?Q?CBh3X0G1DXO9eGQjcUf+hphedKq7j8x9pDZ7iG9OmCOlQHBbEDAnCbq7DO?=
 =?iso-8859-1?Q?GvN8qywwJc7pA0BmRH8VtIeTQrpZUypdOAy46ZeF4ZjtqztQwAJCmkiv/e?=
 =?iso-8859-1?Q?SQ8I9/gbVBRhFO2RoIa5IqbtMIFr4wK/Otbr2nTeQiDoNBmrCpIOQ136WC?=
 =?iso-8859-1?Q?jPezx8uUoSLf0QYAIzZjUmZWkBJGklz7o/0qj2SKdgUcH6HvEjysM8MdpH?=
 =?iso-8859-1?Q?OmGNJPfdbspTiVXXHkl+tQ6d2bY5pMP/mUbxzUbfssXAvc18sX7plDdWTS?=
 =?iso-8859-1?Q?yYvohqqzCQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: VwmcOQc3Y5C/q5pjnuKS5cenC5ghK1FJPjTglsIm/fbpeY+QSM+u/ZAd/Bwgt4tFcY4VKGgJLRym+E7kM/qkGR+tFYaks9rlx45jSgXJCRZs1wzqaONTntCuuNGlf/9vEba3p4sZbRNaq03PzdYud9MV6VdufbxS+vOijQUzK0+wz0GzvO0wuIfXDjCKA4sInA7xHqskHjXcmqkiKyI420PMuM1qGsLL2ry7xch50OWDsVP/e/JG0CKOxuvUza/qqqi/2Lqfxqfvg9YxXnTvYyBZ17wcFxknVJ8pdnFkTc+knXaBsXnsRXF4rFc3YfW44x/Y1lgUJNx0kHrI5WTUBA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b00e6a8-ec6a-4dd9-12b3-08df5704298f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 21:25:50.0940 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /1vABASPcIW1R1zSvFnBO1wKQGsn57IGC5UKiyguhFQ64AYaHH4HrL24S084tWlz87Dexe55G+aM6SWJsbX8Aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR11MB944095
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

On Thu, Dec 10, 2026 at 03:21:12PM -0500, Souza, Jose wrote:
> The changes to xe_drm.h look good to me. I wasn't involved in this, so
> I think Tapani or Lionel were and probably already have it implemented
> it on Mesa I will ask around.

nobody was, just

me, myself, A. I. :)

AI generated the Mesa first user for this:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47281

I should had marked this more like an RFC tbh.

> 
> But ack on the second patch.
> 
> Acked-by: José Roberto de Souza <jose.souza@intel.com>

Thanks a lot for the support.

Please take a look on the Mesa patch there and see if you
still believe it is a good idea overall to sync on the W/a and
let me know.


> 
> On Wed, 2026-12-09 at 17:40 -0500, Rodrigo Vivi wrote:
> > Some workarounds need both the kernel and userspace. Userspace can't
> > tell if the running kernel has its part, so it either assumes it or
> > guesses from the kernel version.
> > 
> > This adds a query with the ids of the workarounds xe applied on the
> > device. Mesa uses it for Wa_14026781792. Each entry has flags, so the
> > workarounds applied by GuC can be added later.
> > 
> > Patch 1 tracks the whitelist entries, so Wa_14024997852 shows up.
> > Patch 3 makes sure new workaround names keep working with the query.
> > 
> > Tested on BMG: the query matches debugfs, the IGT test passes, and
> > iris and anv use it.
> > 
> > Mesa: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47281
> > IGT:
> > https://lore.kernel.org/r/cover.1796855763.git.rodrigo.vivi@intel.com
> > 
> > Test-with: cover.1796855763.git.rodrigo.vivi@intel.com
> > 
> > An AI coding assistant wrote most of the code and the IGT test. I
> > reviewed and tested all of it.
> > 
> > Rodrigo Vivi (3):
> >   drm/xe: Track active whitelist entries
> >   drm/xe: Add query for the applied workarounds
> >   drm/xe/tests: Check the workaround names
> > 
> >  drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c |  53 +++++++++
> >  drivers/gpu/drm/xe/xe_device.c                |   4 +
> >  drivers/gpu/drm/xe/xe_device_types.h          |   6 +
> >  drivers/gpu/drm/xe/xe_gt_types.h              |   2 +
> >  drivers/gpu/drm/xe/xe_query.c                 |  34 ++++++
> >  drivers/gpu/drm/xe/xe_reg_whitelist.c         |   7 +-
> >  drivers/gpu/drm/xe/xe_reg_whitelist.h         |   2 -
> >  drivers/gpu/drm/xe/xe_wa.c                    | 103
> > +++++++++++++++++-
> >  drivers/gpu/drm/xe/xe_wa.h                    |   3 +
> >  include/uapi/drm/xe_drm.h                     |  45 ++++++++
> >  10 files changed, 251 insertions(+), 8 deletions(-)
