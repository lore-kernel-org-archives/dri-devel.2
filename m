Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987C6606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 13:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nCNB8ve6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0622B10E58B;
	Wed,  2 Dec 2026 13:43:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 760F210E58B;
 Wed,  2 Dec 2026 13:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796218981; x=1827754981;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=a6Sn+cu+IAHgEaLJ7chq7GcbKm45PHupgJ3Ih6KaGrQ=;
 b=nCNB8ve6CviJyHPbmWn3SUeLGkF+FXc8juz7W0vzTvbsc7/wXpe/3KPw
 in/cuRzFMnautXZTzfcHBfFKaGle5WrVnWEMlzs2q93f/xRIFzFKdYBIX
 gnJKmw/KWTGRv/nCQz02bXstaxSL/nf9tuasG8owVP5/0bOV37eWcsNtF
 YddkiilVRUCVF9HoXED6Et5A56wFsdzA4JIPvGvza5DSZtt3ik/96Hkwu
 5kD4EUFLxwxwUKBjAtSnb/dfYqynkQSZM0VOBQ4vioWgVNR1PDGhxGDIB
 BiB4O0UIO2tijA5lRa0yyqE5SETXQvzRlYFzHqlK4eV+GuoOIla3Z1F8/ w==;
X-CSE-ConnectionGUID: h7i/yocXThy64FcbyPfs2A==
X-CSE-MsgGUID: qlDvkDWjRem2deldE1xqeA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5146592"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5146592"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:41:25 -0800
X-CSE-ConnectionGUID: xj/MXW4nR5KOZFNIW6U72Q==
X-CSE-MsgGUID: PWk8KM2TT3mw8nyTyYV96Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13756124"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:41:25 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:41:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 05:41:24 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:41:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SOggV8ArDsqFN79XQSNfgAQcitvw7MmSfejrjPoj2d4Yc009cDxBS3rmrwiC27x8ayevi8qjNPC43mqvL3DXvRgkjD1BYG/zKy6tIFKesVCUIkRkYNIe/eUa2E8wjqlCjc/FihdPdKWIXWoHQiLIAyg6GvxpxlnyolIiLaDFtIdPgH0fQiqBK4NLT5fra05hPAYZUvsg0NqH+D9XiapYEk/Xq8RVR+8dErcP4f9cKq0CvqnRpRDehI1vwkNIsa/VcS9DlvXx3RhguMfhD62rARbmRaHd9JEc/LLf1hI4eWcOlHkJB7PkW22nCFcxVVh9xPmgqI2uVZdwBR0tmetPeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iEgV7D5m9WLjOoGNUBU9LI6m31gq7hYxW86HZnV1L1o=;
 b=LVVtR4N4FO2nN/rqnZwxQKrVWxXhimoypPBEPAFtCf7An8QVVjDwXcFLWs2TUK7zlTy/ZALNdxCLRN5X6xd30P8m6QejFXjWESowKof/q8FsKFPKP7m3xLMAkPxm1q8Th3N8BUcqJMtA6xvKYKdJwd3JBh+kipX5XDRk9/R+OkcxLnEljcp2gv9h7y2ibw8UEH+L376LqKB7J0NimcPFdBGVvhvVGCn9cvnoJrFYih4Bb3JaDC4USjRyyZ2Fn+zUycK8lwZkRWFOicUwd4EKbM085DQTOkpR77nqkEJym/hlkoUUSGzmhNxxUSzPCSUYUy1zQWio6CwETS007PTshw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SN7PR11MB8041.namprd11.prod.outlook.com (2603:10b6:806:2ec::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:41:20 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:41:20 +0000
Date: Wed, 2 Dec 2026 08:41:16 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <dri-devel@lists.freedesktop.org>, Aravind Iddamsetty
 <aravind.iddamsetty@linux.intel.com>, <intel-xe@lists.freedesktop.org>,
 "Jakub Kicinski" <kuba@kernel.org>, Raag Jadav <raag.jadav@intel.com>, Zack
 McKevitt <zachary.mckevitt@oss.qualcomm.com>, Jeff Hugo
 <jeff.hugo@oss.qualcomm.com>
Subject: Re: [PATCH v7 2/3] drm/ras: Add retired-pages node type
Message-ID: <axAf_ML27pdBYvuC@intel.com>
References: <cover.1796060999.git.rodrigo.vivi@intel.com>
 <dfa9baca79a59238e261ffa8657a01e55a38073e.1796060999.git.rodrigo.vivi@intel.com>
 <0b12198d-ab02-42b1-8c19-c12457c19131@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0b12198d-ab02-42b1-8c19-c12457c19131@intel.com>
X-ClientProxiedBy: SJ0PR03CA0348.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SN7PR11MB8041:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e960eb7-2bdc-4c41-dca8-08df5079f24d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261102123227099003|261102130727099003|261009220027099003|261009221227099003|261009221727099003|261009223327099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: WE8cKAS1gLkgog5YHeMb42g3Oa3f6N+qcur6hC3FeOVXFfPOqpr8c+4a32KrJvEHaUn82ZfYrezIzJ0LAjxdsmwpjtKQKjTaR4JrBvMA9+e20UdfYv1EsLyAhnU+4Hw9ddbZf2HjF6uWdzyWavLn29rTy1YfHk4o8ZGaUxhunG5au6PYaHpGevZ40/TMQCXGMkrC8HHx+vXvTxmT/a22QtJJcr3LnbdbjBEzxCMVHP0/0IwyK7Ku16a2g7WvTvxIxiJ+RVAUb6f7HFMVLwfMZ8PxMEStYhBg6Ad6WMFvX4tI9ySryAOXwGomgWZufWuKM/bBr/E8VUhDjBTwWhf9JloRQJKQFSqwqRAS/iyXM6pJG2qgHTV2SwaYvtgWWxw0EbHbsADIEPnmaH3LxYgLcVplfXVtjpBvAreoeXMj+GTTBMRHJkqsiMajZaoLcmoq0ZXBNwESAwdRmjt/olk4IxLsuohbMap8z2I3ccdrV0zBWQHSx/Mu5kVAy7kzW+U3r5aoY4vjOQ50ObBLylGUe5wy71xV1glgLsCuOF6bmy//M0fWz16QZy4GK+ALSu9ztQpiH5NiBsBcLy2i0kAg4ahLcbpPRkao5TCPsoxZnKH/aXosRKSK5mFJrGuMjd2FclMA2ycTCU3EHYpxKTIS6q7OiiAzkAwxsFCi++lfdfc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261102130727099003)(261009220027099003)(261009221227099003)(261009221727099003)(261009223327099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?eLgERwWO4T7TclKTVivc9Sd1M0zD06WX22KpFKlSI3hZyHlsXGDR3bApx0?=
 =?iso-8859-1?Q?tZtCZ8M6gBAq+VaxazfoPEWJYw/WNF+zoXfdXlsKmMILDmpbddMVpnImmJ?=
 =?iso-8859-1?Q?6ZoI8v/qAIA0vvwCc6c/g+QZM/0NZyghZfKSJvsrT1D+2pbMH9DbNePUNa?=
 =?iso-8859-1?Q?tGjnoRyvi4bq/gYJHU11wfewrZz7bzNLtYu7e6DGFJToMDqqmSg1zUypLf?=
 =?iso-8859-1?Q?XE50dpxx3814ptc7FBBQIGl8iMNt/FEtJDrROe3wdLuzdAUdRzjUu1M8Tv?=
 =?iso-8859-1?Q?/rfsyVkXH9vHDabuDy6BP12s0D1VnSb8YSVcaKy5E3SR4SkXDXpD47P4Pa?=
 =?iso-8859-1?Q?KFAeQ0IyZ3zHYouKoOhKs8NCKYcOjbXiFCk3E9n0h6VAhTiXCNjty9OUWi?=
 =?iso-8859-1?Q?FzSoxoyzTOsM7GZZ6TNAVRqL7e397PYpjgHXEogGXPjYI4bqgwxmehsib2?=
 =?iso-8859-1?Q?nP73juWI6T7zoBWuNQp+RtCa3p/Ubn8jTVA8dFo5Mkir6tssmqVYGWEu5L?=
 =?iso-8859-1?Q?PNXc2fNYavDaLjL0qpUhx83OrzrI/Y4iQZlLacsI2PKz7JpubaaLEg/ibg?=
 =?iso-8859-1?Q?yT2khYg1YclecSQMSuuBAfMKKfjv/VnM4aCF+mSPjdPqsNRhd1vDpHEb4n?=
 =?iso-8859-1?Q?+Ml/PokX4faF/vlbtdTD/rF8MRM95ZGVstKG8Z8vF6EKbFY9gKKE1rYKL0?=
 =?iso-8859-1?Q?o8u5lPFb14vayYpzBDM/PCyt5+ed+1lN29Ggg0mjYOMOlFmr3y4fZSiYuD?=
 =?iso-8859-1?Q?B1/rkT76xJhltrc+TCVNVQQZzo0C8UGwyxVYoMpA/w1dEnXq+urh2d5Kda?=
 =?iso-8859-1?Q?SoO1k3o3ttizCkZ3Yx/77Ja3/ve3yz/ZToVCSdfruQwcIoph8gRuOoWcrN?=
 =?iso-8859-1?Q?Elfrml8CU3YW3bB10DDnkSLljW5l89Xb49jFNifplWWzkOUcoX18uW9RkD?=
 =?iso-8859-1?Q?k8arr8fjVz+IL/aX2jGzA70cjG+TzLiKxGXpYPlS6ijc3CdSox07xQl52p?=
 =?iso-8859-1?Q?xxiO8DEnuzFun71R8QEtIk5Fnij77KV2PxNbp3lrSyMgdlfI+mm8Nqq7mW?=
 =?iso-8859-1?Q?AmgXTklHHb+sAJmwwxkydsp0tfo7m4Kn04JSYc91/e/5AeBxOC/rl+3hTV?=
 =?iso-8859-1?Q?UoVGNiKnqIYGGflf9i7fkkEvOf2Ya2PC8z1XURHO31U8hNCjxmUmH+SJHo?=
 =?iso-8859-1?Q?9nVVWOo7g6Db/QDkmfr6EGDRc+G9dRuCt3wxGSjzDiwCuTN5LvijutyLux?=
 =?iso-8859-1?Q?1sR0+S0odwXFVuasB+wpdHh1GLq1J5bqLBJzYS3wRxXgo6W6lFQt513xPR?=
 =?iso-8859-1?Q?BapwwLJD1O4Iw/zfnfDzAVXhA0RbFcKxJXAC1yL7wYSEuO4DoD7RhZ65Tt?=
 =?iso-8859-1?Q?tmM0MPw10zLO6CVdkP60WMDFWACPtiyibpIsOPAjgLhOeuIU0G+yHnMog0?=
 =?iso-8859-1?Q?uqu3Rvc85Z/cJj/d+/pxlujjloHSKwsLIXBq93eBwVXtx45Oc96Qx34SFT?=
 =?iso-8859-1?Q?zDzYNve7+dmkpFMVUfO1+A6Ydzsd3qO68Xnp5M2GEC61pUtOmjWt9lyjrY?=
 =?iso-8859-1?Q?1lVNRNzQND36H6tuhyPGepj/LQjYWV+idqydS5ILwMhxkwz/U0krWRZZoJ?=
 =?iso-8859-1?Q?QR9QOX6II8XlE1E6nNJV82FrgmgKQojn6XLEkvi3Czhvl2rlP7VUL4WZEI?=
 =?iso-8859-1?Q?tLbZWG7kUBWsz+hw/faJH3CnQH0QHtqgQG1uXVTBWnbPCXCBGvkVOXJ54W?=
 =?iso-8859-1?Q?Ie7hbhcy9kb5ZFzDgDKgETHQl81A6P9Tw4DDt8/RoYPbRNYq+JH1CIUDbs?=
 =?iso-8859-1?Q?e+8VFYqNew=3D=3D?=
X-Exchange-RoutingPolicyChecked: C6QcWbZpcLtFYYxQLNaQ3f4oTVLFb3qtzVJtJIphnqxpWT402IQAR34rUj5/8I3vgGjErpA3JGUvZiIoHL2MCJH5d/+6Bz4gtPN/AO969aCbboiwMffP0hu1fE0TSP3st6VY8ymZaNKrnevXPPlgBmh1M05Jk2j9S3qq/LI6IoP2MBBORT39c9Hy9xkkz4gCU4yvUkKIyjees+4DMobDNfmTwX6O1MBrM2wtUW7Y9cVwnUAYldteIYf2RbQNJCDM4oxH9jCdLHFalWaOYckkTyHP2fkdTXqFVP+5ZGk4v+vqNl8h2S0HAk8Wto7RbiYo+/FBDtMkEVt5ZvxkqxQw4Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e960eb7-2bdc-4c41-dca8-08df5079f24d
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:41:20.0030 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fYEYWrw+ZlLZMA8/MkVZF74nxpMrT96nhcpWHJLmbjuTjBavKQM6x8TIdI6e+24o0hKKlcD9AZlFqICCHiw3sQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8041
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 02:32:31PM +0530, Tauro, Riana wrote:
> 
> On 30-11-2026 23:23, Rodrigo Vivi wrote:
> > From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> > 
> > Add a retired-pages node type to drm-ras so drivers can report the
> > memory pages they have taken out of service, with two operations:
> > 
> >   - get-retired-pages: dump one entry per page with its address, size
> >     and status (retired, pending or failed). The list is read once, when
> >     the dump starts.
> >   - get-retired-pages-info: return the maximum number of pages that can
> >     be retired.
> > 
> > v3 (Rodrigo+LLM):
> >   - Split the drm-ras core from the xe user.
> >   - Flatten the page attributes and name the node type retired-pages
> >     instead of retired-resources, avoiding the over-wrapping
> >     anti-pattern pointed out by Jakub: the type-specific nest and the
> >     resource-type enum are gone.
> >   - Use uint for address, size and max-pages, no pad (Jakub).
> >   - Start the status enum at 1.
> >   - Move max-pages to its own do operation instead of a leading dump
> >     entry.
> >   - Set NLM_F_DUMP_INTR from a driver generation counter.
> >   - Report unknown node IDs with NL_SET_BAD_ATTR.
> >   - Removed deprecated Assisted-by tag.
> > 
> > v4 (Rodrigo+LLM):
> >   - Check the dump consistency once a page message is filled (Sashiko),
> >     and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
> >     not lost.
> >   - Make the error-counter operations reject other node types (Sashiko).
> >   - Hold a node reference in the new handlers (local Sashiko).
> >   - Rebase on the telemetry node type, moving the type check of its
> >     handlers into drm_ras_node_get().
> > 
> > v5 (Rodrigo+LLM):
> >   - Split the node and callback checks in the clear-error-counter doit,
> >     and write the new handlers like the error-counter ones, with
> >     put_node labels and an inline dump loop, for consistency (Riana).
> >   - Drop node-id from the dump entries (Riana).
> > 
> > v6 (Rodrigo+LLM):
> >   - Take a snapshot of the retired pages when the dump starts, instead of
> >     asking the driver for each page, so large lists are dumped in linear
> >     time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
> >     generation counter are gone (Riana).
> >   - Move the type check of drm_ras_node_get() to its own patch (Riana).
> >   - Let drm-ras own the snapshot array, which drivers fill with
> >     drm_ras_retired_pages_add(), and do not sort it (Riana).
> >   - Pass the info to the driver in a struct, so it can grow, and drop
> >     node-id from the get-retired-pages-info reply (Riana).
> >   - Document each retired-page-status value, which also documents them
> >     in the uAPI header, and reword the max-pages and info docs (Riana).
> >   - Name the dump hooks pre/post like the other drm-ras ones, and use
> >     struct nlattr for the message headers (Riana).
> > 
> > v7 (Rodrigo+LLM):
> >   - Move the clear-error-counter split to the node type patch (Riana).
> 
> There is documentation missing in drm-ras.rst. If there is a new rev can we
> add that too.

Added in v8: the retired-pages node type, the two commands, and ynl
examples.

> 
> > 
> > Cc: Jakub Kicinski <kuba@kernel.org>
> > Cc: Riana Tauro <riana.tauro@intel.com>
> > Cc: Raag Jadav <raag.jadav@intel.com>
> > Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
> > Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
> > Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> > Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> > Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > ---
> >   Documentation/netlink/specs/drm_ras.yaml |  78 +++++++-
> >   drivers/gpu/drm/drm_ras.c                | 240 ++++++++++++++++++++++-
> >   drivers/gpu/drm/drm_ras_nl.c             |  26 +++
> >   drivers/gpu/drm/drm_ras_nl.h             |   6 +
> >   include/drm/drm_ras.h                    |  68 +++++++
> >   include/uapi/drm/drm_ras.h               |  34 +++-
> >   6 files changed, 446 insertions(+), 6 deletions(-)
> > 
> > diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
> > index 0f1ceb705d3d..7cab42685568 100644
> > --- a/Documentation/netlink/specs/drm_ras.yaml
> > +++ b/Documentation/netlink/specs/drm_ras.yaml
> > @@ -16,16 +16,33 @@ definitions:
> >       type: enum
> >       name: node-type
> >       value-start: 1
> > -    entries: [error-counter, telemetry]
> > +    entries: [error-counter, telemetry, retired-pages]
> >       doc: >-
> >            Type of the node. The error-counter nodes expose reliability counters
> > -         for a hardware/software component, and telemetry nodes expose an
> > -         interface for reading and writing telemetry values to a device.
> > +         for a hardware/software component, telemetry nodes expose an
> > +         interface for reading and writing telemetry values to a device, and
> > +         retired-pages nodes list the memory pages that have been taken out
> > +         of service.
> >     -
> >       type: flags
> >       name: telemetry-field-mode
> >       entries: [read, write]
> >       doc: Bitmask of access modes supported by a telemetry field.
> > +  -
> > +    type: enum
> > +    name: retired-page-status
> > +    value-start: 1
> > +    doc: Status of a retired page.
> > +    entries:
> > +      -
> > +        name: retired
> > +        doc: The page is reserved and out of service.
> > +      -
> > +        name: pending
> > +        doc: The retirement is queued, but the reservation is not complete yet.
> > +      -
> > +        name: failed
> > +        doc: The reservation failed, and the page may still be in use.
> >   attribute-sets:
> >     -
> > @@ -140,6 +157,30 @@ attribute-sets:
> >           doc: >-
> >                Bitmask of access modes (read/write) supported by the
> >                telemetry field.
> > +  -
> > +    name: retired-page-attrs
> > +    attributes:
> > +      -
> > +        name: node-id
> > +        type: u32
> > +        doc: Node ID targeted by this retired pages operation.
> > +      -
> > +        name: address
> > +        type: uint
> > +        doc: Device address of the retired page.
> 
> Sorry.. I missed this in previous revision.
> I was testing this today and saw addresses as decimal.
> 
> Addresses are conventionally shown in hex in the kernel, matching dmesg
> conventions.
> Can we change the type to u64 and add display-hint: hex accordingly?
> 
> ynl tool doesn't consider the display-hint for uint.
> 
>          name: address
> -        type: uint
> +        type: u64
>          doc: Device address of the retired page.
> +        display-hint: hex
> 
> 
> $ sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id":2}'
> [{'address': '0x512000', 'size': 4096, 'status': 'retired'},
>  {'address': '0x510000', 'size': 4096, 'status': 'retired'},,
>  {'address': '0x511000', 'size': 4096, 'status': 'retired'},
>  {'address': '0x513000', 'size': 4096, 'status': 'retired'}]

Let's keep the uint and respect Jakub's ask and the written netlink
review-prompt rules. The uAPI contract is a number, how it is shown
is up to each tool. For instance our current ones:

$ sudo drm_ras -n 2
max-pages: 64
0x00000002fb5bb000      0x1000  retired
0x00000002fb5bc000      0x1000  retired
0x00000002fb5bd000      0x1000  retired

$ sudo xpu-smi stats -d 0 --list-offline-pages
Device 0 (0000:03:00.0) - Offline Memory Pages: 10

  Address                Size (bytes)
  0x00000002FB5B6000     4096
  0x00000002FB5B7000     4096
  0x00000002FB5B8000     4096
  ...

ynl is the one that doesn't, because it applies display-hint when
encoding uint but not when decoding it. I have two small follow-ups:
 - tools: ynl: apply display-hint to uint and sint
 - drm/ras: Show retired page addresses in hex

They don't change the uAPI or the generated code, so I'm keeping them
out of v8 and will send them separately, the ynl one to netdev.

> 
> Thanks
> Riana
> 
> > +      -
> > +        name: size
> > +        type: uint
> > +        doc: Size of the retired page in bytes.
> > +      -
> > +        name: status
> > +        type: u32
> > +        doc: Retirement status of the page.
> > +        enum: retired-page-status
> > +      -
> > +        name: max-pages
> > +        type: uint
> > +        doc: Maximum number of pages that can be retired.
> >   operations:
> >     list:
> > @@ -287,6 +328,37 @@ operations:
> >               - field
> >               - field-name
> >               - mode
> > +    -
> > +      name: get-retired-pages
> > +      doc: >-
> > +           Retrieve the pages retired on a retired-pages node, one entry per
> > +           page. The list is read once, when the dump starts.
> > +      attribute-set: retired-page-attrs
> > +      flags: [admin-perm]
> > +      dump:
> > +        pre: drm-ras-nl-pre-retired-pages
> > +        post: drm-ras-nl-post-retired-pages
> > +        request:
> > +          attributes:
> > +            - node-id
> > +        reply:
> > +          attributes:
> > +            - address
> > +            - size
> > +            - status
> > +    -
> > +      name: get-retired-pages-info
> > +      doc: >-
> > +           Retrieve the retired pages info of a retired-pages node.
> > +      attribute-set: retired-page-attrs
> > +      flags: [admin-perm]
> > +      do:
> > +        request:
> > +          attributes:
> > +            - node-id
> > +        reply:
> > +          attributes:
> > +            - max-pages
> >   mcast-groups:
> >     list:
> > diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
> > index c9707d69611d..618b6a44c95b 100644
> > --- a/drivers/gpu/drm/drm_ras.c
> > +++ b/drivers/gpu/drm/drm_ras.c
> > @@ -69,6 +69,14 @@
> >    *     Each field contains the uAPI defined enum string, its numerical value,
> >    *     and its mode bitmask, which encodes read/write capabilities.
> >    *
> > + * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
> > + *     Userspace must provide Node ID.
> > + *     Returns one entry per page with its address, size and status.
> > + *
> > + * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
> > + *     Userspace must provide Node ID.
> > + *     Returns the maximum number of pages that can be retired.
> > + *
> >    * Node registration:
> >    *
> >    * - drm_ras_node_register(): Registers a new node and assigns
> > @@ -121,6 +129,13 @@
> >    *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
> >    *       to enforce permissions checks on telemetry operations.
> >    *
> > + * - RETIRED_PAGES:
> > + *     + The driver must implement the query_retired_pages() callback, adding
> > + *       each retired page of the node to the snapshot of the dump with
> > + *       drm_ras_retired_pages_add().
> > + *     + The driver can implement query_retired_pages_info() to report the
> > + *       maximum number of pages that can be retired.
> > + *
> >    * Netlink handlers:
> >    *
> >    * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
> > @@ -147,10 +162,26 @@
> >    * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
> >    *   dumpit operation, enumerating all telemetry fields and their supported
> >    *   access modes for a telemetry node.
> > + * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
> > + *   taking a snapshot of the retired pages of a specific node.
> > + * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
> > + *   operation, listing the retired pages of the snapshot.
> > + * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
> > + *   freeing the snapshot.
> > + * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
> > + *   doit operation, fetching the retired pages info of a specific node.
> >    */
> >   static DEFINE_XARRAY_ALLOC(drm_ras_xa);
> > +/* State of a GET_RETIRED_PAGES dump */
> > +struct drm_ras_retired_pages_ctx {
> > +	/* Snapshot of the retired pages, taken when the dump starts */
> > +	struct drm_ras_retired_pages snapshot;
> > +	/* Index of the next page of @snapshot to dump */
> > +	u32 next;
> > +};
> > +
> >   /*
> >    * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
> >    * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
> > @@ -162,6 +193,8 @@ struct drm_ras_ctx {
> >   	unsigned long restart;
> >   	/* Node targeted by a telemetry get/set doit */
> >   	struct drm_ras_node *node;
> > +	/* State of a retired pages dump */
> > +	struct drm_ras_retired_pages_ctx retired;
> >   };
> >   static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
> > @@ -789,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
> >   	return ret;
> >   }
> > +static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
> > +{
> > +	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
> > +	struct drm_ras_node *node;
> > +
> > +	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
> > +	if (!node)
> > +		NL_SET_BAD_ATTR(info->extack, attr);
> > +
> > +	return node;
> > +}
> > +
> > +static int msg_put_retired_page(struct sk_buff *msg,
> > +				const struct drm_ras_retired_page *page)
> > +{
> > +	int ret;
> > +
> > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
> > +}
> > +
> > +/**
> > + * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
> > + * @list: Snapshot passed to the query_retired_pages() callback
> > + * @page: Retired page to add
> > + *
> > + * Return: 0 on success, or -ENOMEM if @list cannot grow.
> > + */
> > +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > +			      const struct drm_ras_retired_page *page)
> > +{
> > +	struct drm_ras_retired_page *pages;
> > +	u32 capacity;
> > +
> > +	if (list->count == list->capacity) {
> > +		capacity = max(16U, 2 * list->capacity);
> > +		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
> > +		if (!pages)
> > +			return -ENOMEM;
> > +
> > +		list->pages = pages;
> > +		list->capacity = capacity;
> > +	}
> > +
> > +	list->pages[list->count++] = *page;
> > +
> > +	return 0;
> > +}
> > +EXPORT_SYMBOL(drm_ras_retired_pages_add);
> > +
> > +/**
> > + * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
> > + * @cb: Callback context for multi-part dumps
> > + *
> > + * Return: 0 on success, or a negative error code on failure.
> > + */
> > +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
> > +{
> > +	const struct genl_info *info = genl_info_dump(cb);
> > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > +	struct drm_ras_node *node;
> > +	int ret;
> > +
> > +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> > +		return -EINVAL;
> > +
> > +	node = get_retired_pages_node(info);
> > +	if (!node)
> > +		return -ENOENT;
> > +
> > +	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
> > +	drm_ras_node_put(node);
> > +	if (ret)
> > +		kvfree(ctx->retired.snapshot.pages);
> > +
> > +	return ret;
> > +}
> > +
> > +/**
> > + * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
> > + * @skb: Netlink message buffer
> > + * @cb: Callback context for multi-part dumps
> > + *
> > + * Appends one message per retired page of the snapshot. The dump resumes from
> > + * the next page after a buffer overflow.
> > + *
> > + * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
> > + *         (requires multi-part continuation), or a negative error code on
> > + *         failure.
> > + */
> > +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> > +					struct netlink_callback *cb)
> > +{
> > +	const struct genl_info *info = genl_info_dump(cb);
> > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > +	struct nlattr *hdr;
> > +	int ret = 0;
> > +
> > +	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
> > +		hdr = genlmsg_iput(skb, info);
> > +		if (!hdr) {
> > +			ret = -EMSGSIZE;
> > +			break;
> > +		}
> > +
> > +		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
> > +		if (ret) {
> > +			genlmsg_cancel(skb, hdr);
> > +			break;
> > +		}
> > +
> > +		genlmsg_end(skb, hdr);
> > +	}
> > +
> > +	return ret;
> > +}
> > +
> > +/**
> > + * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
> > + * @cb: Callback context for multi-part dumps
> > + *
> > + * Return: 0.
> > + */
> > +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
> > +{
> > +	struct drm_ras_ctx *ctx = (void *)cb->ctx;
> > +
> > +	kvfree(ctx->retired.snapshot.pages);
> > +
> > +	return 0;
> > +}
> > +
> > +/**
> > + * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
> > + * @skb: Netlink message buffer
> > + * @info: Generic Netlink info containing attributes of the request
> > + *
> > + * Return: 0 on success, or negative errno on failure.
> > + */
> > +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> > +					   struct genl_info *info)
> > +{
> > +	struct drm_ras_retired_pages_info pages_info = {};
> > +	struct drm_ras_node *node;
> > +	struct sk_buff *msg;
> > +	struct nlattr *hdr;
> > +	int ret;
> > +
> > +	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
> > +		return -EINVAL;
> > +
> > +	node = get_retired_pages_node(info);
> > +	if (!node)
> > +		return -ENOENT;
> > +
> > +	if (!node->query_retired_pages_info) {
> > +		ret = -EOPNOTSUPP;
> > +		goto put_node;
> > +	}
> > +
> > +	ret = node->query_retired_pages_info(node, &pages_info);
> > +	if (ret)
> > +		goto put_node;
> > +
> > +	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
> > +	if (!msg) {
> > +		ret = -ENOMEM;
> > +		goto put_node;
> > +	}
> > +
> > +	hdr = genlmsg_iput(msg, info);
> > +	if (!hdr) {
> > +		ret = -EMSGSIZE;
> > +		goto free_msg;
> > +	}
> > +
> > +	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
> > +	if (ret)
> > +		goto cancel_msg;
> > +
> > +	genlmsg_end(msg, hdr);
> > +
> > +	drm_ras_node_put(node);
> > +
> > +	return genlmsg_reply(msg, info);
> > +
> > +cancel_msg:
> > +	genlmsg_cancel(msg, hdr);
> > +free_msg:
> > +	nlmsg_free(msg);
> > +put_node:
> > +	drm_ras_node_put(node);
> > +	return ret;
> > +}
> > +
> >   /**
> >    * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
> >    * @ops: Generic netlink operations
> > @@ -1106,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
> >   	if (!node->device_name || !node->node_name)
> >   		return -EINVAL;
> > -	/* Currently, only Error Counter and Telemetry endpoints are supported */
> >   	switch (node->type) {
> >   	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
> >   		/* Mandatory entries for Error Counter Node */
> > @@ -1118,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
> >   		if (!node->telemetry_get || !node->telemetry_fields)
> >   			return -EINVAL;
> >   		break;
> > +	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
> > +		if (!node->query_retired_pages)
> > +			return -EINVAL;
> > +		break;
> >   	default:
> >   		return -EINVAL;
> >   	}
> > diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
> > index 589c6445eff7..3fadd8742760 100644
> > --- a/drivers/gpu/drm/drm_ras_nl.c
> > +++ b/drivers/gpu/drm/drm_ras_nl.c
> > @@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
> >   	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
> >   };
> > +/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
> > +static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> > +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> > +};
> > +
> > +/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
> > +static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
> > +	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
> > +};
> > +
> >   /* Ops table for drm_ras */
> >   static const struct genl_split_ops drm_ras_nl_ops[] = {
> >   	{
> > @@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
> >   		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
> >   		.flags		= GENL_CMD_CAP_DUMP,
> >   	},
> > +	{
> > +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
> > +		.start		= drm_ras_nl_pre_retired_pages,
> > +		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
> > +		.done		= drm_ras_nl_post_retired_pages,
> > +		.policy		= drm_ras_get_retired_pages_nl_policy,
> > +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> > +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
> > +	},
> > +	{
> > +		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> > +		.doit		= drm_ras_nl_get_retired_pages_info_doit,
> > +		.policy		= drm_ras_get_retired_pages_info_nl_policy,
> > +		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
> > +		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
> > +	},
> >   };
> >   static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
> > diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
> > index 7a1cba70fd50..9d6c43279eb1 100644
> > --- a/drivers/gpu/drm/drm_ras_nl.h
> > +++ b/drivers/gpu/drm/drm_ras_nl.h
> > @@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
> >   void
> >   drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
> >   			  struct sk_buff *skb, struct genl_info *info);
> > +int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
> > +int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
> >   int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
> >   				 struct netlink_callback *cb);
> > @@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
> >   int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
> >   int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
> >   					    struct netlink_callback *cb);
> > +int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
> > +					struct netlink_callback *cb);
> > +int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
> > +					   struct genl_info *info);
> >   enum {
> >   	DRM_RAS_NLGRP_ERROR_REPORT,
> > diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
> > index 76bdcc6f96a5..26bc9006f0d7 100644
> > --- a/include/drm/drm_ras.h
> > +++ b/include/drm/drm_ras.h
> > @@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
> >   	u32 mode;
> >   };
> > +/**
> > + * struct drm_ras_retired_page - A retired page reported by a driver
> > + */
> > +struct drm_ras_retired_page {
> > +	/** @address: Device address of the page. */
> > +	u64 address;
> > +	/** @size: Size of the page in bytes. */
> > +	u64 size;
> > +	/** @status: Retirement status (enum drm_ras_retired_page_status). */
> > +	enum drm_ras_retired_page_status status;
> > +};
> > +
> > +/**
> > + * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
> > + *
> > + * Owned by drm-ras. Drivers only add pages to it with
> > + * drm_ras_retired_pages_add().
> > + */
> > +struct drm_ras_retired_pages {
> > +	/** @pages: Array of the retired pages. */
> > +	struct drm_ras_retired_page *pages;
> > +	/** @count: Number of pages in @pages. */
> > +	u32 count;
> > +	/** @capacity: Number of pages @pages can hold. */
> > +	u32 capacity;
> > +};
> > +
> > +/**
> > + * struct drm_ras_retired_pages_info - Retired pages info of a node
> > + */
> > +struct drm_ras_retired_pages_info {
> > +	/** @max_pages: Maximum number of pages that can be retired. */
> > +	u64 max_pages;
> > +};
> > +
> >   /**
> >    * struct drm_ras_node - A DRM RAS Node
> >    */
> > @@ -184,6 +219,34 @@ struct drm_ras_node {
> >   	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
> >   			     s64 *status);
> > +	/* Retired-Pages Related Callbacks */
> > +
> > +	/**
> > +	 * @query_retired_pages:
> > +	 *
> > +	 * This callback is used by drm-ras to take a snapshot of the retired
> > +	 * pages of a node. It must add each retired page of the node to @list
> > +	 * with drm_ras_retired_pages_add().
> > +	 *
> > +	 * The @query_retired_pages is a mandatory callback for
> > +	 * retired_pages_node.
> > +	 *
> > +	 * Returns: 0 on success, negative error code on failure.
> > +	 */
> > +	int (*query_retired_pages)(struct drm_ras_node *node,
> > +				   struct drm_ras_retired_pages *list);
> > +
> > +	/**
> > +	 * @query_retired_pages_info:
> > +	 *
> > +	 * This callback is used by drm-ras to query the retired pages info of a
> > +	 * node.
> > +	 *
> > +	 * Returns: 0 on success, negative error code on failure.
> > +	 */
> > +	int (*query_retired_pages_info)(struct drm_ras_node *node,
> > +					struct drm_ras_retired_pages_info *info);
> > +
> >   	/** @priv: Driver private data */
> >   	void *priv;
> > @@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
> >   void drm_ras_node_unregister(struct drm_ras_node *node);
> >   int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
> >   			   u32 value);
> > +int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > +			      const struct drm_ras_retired_page *page);
> >   #else
> >   static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
> >   static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
> >   static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
> >   					 const char *error_name, u32 value)
> >   { return 0; }
> > +static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
> > +					    const struct drm_ras_retired_page *page)
> > +{ return 0; }
> >   #endif
> >   #endif
> > diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
> > index 56e0588af5d5..834741da2459 100644
> > --- a/include/uapi/drm/drm_ras.h
> > +++ b/include/uapi/drm/drm_ras.h
> > @@ -12,12 +12,14 @@
> >   /*
> >    * Type of the node. The error-counter nodes expose reliability counters for a
> > - * hardware/software component, and telemetry nodes expose an interface for
> > - * reading and writing telemetry values to a device.
> > + * hardware/software component, telemetry nodes expose an interface for reading
> > + * and writing telemetry values to a device, and retired-pages nodes list the
> > + * memory pages that have been taken out of service.
> >    */
> >   enum drm_ras_node_type {
> >   	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
> >   	DRM_RAS_NODE_TYPE_TELEMETRY,
> > +	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
> >   };
> >   /*
> > @@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
> >   	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
> >   };
> > +/**
> > + * enum drm_ras_retired_page_status - Status of a retired page.
> > + * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
> > + *   service.
> > + * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
> > + *   reservation is not complete yet.
> > + * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
> > + *   may still be in use.
> > + */
> > +enum drm_ras_retired_page_status {
> > +	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
> > +	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
> > +	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
> > +};
> > +
> >   enum {
> >   	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
> >   	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
> > @@ -73,6 +90,17 @@ enum {
> >   	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
> >   };
> > +enum {
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
> > +
> > +	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
> > +	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
> > +};
> > +
> >   enum {
> >   	DRM_RAS_CMD_LIST_NODES = 1,
> >   	DRM_RAS_CMD_GET_ERROR_COUNTER,
> > @@ -83,6 +111,8 @@ enum {
> >   	DRM_RAS_CMD_TELEMETRY_GET,
> >   	DRM_RAS_CMD_TELEMETRY_SET,
> >   	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
> > +	DRM_RAS_CMD_GET_RETIRED_PAGES,
> > +	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
> >   	__DRM_RAS_CMD_MAX,
> >   	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
