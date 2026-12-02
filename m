Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E17E8606A32A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 16:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HpiOlt+h
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C071112381;
	Wed,  2 Dec 2026 16:40:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03A181123A9;
 Wed,  2 Dec 2026 16:40:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796229601; x=1827765601;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=tJzSAIrUbfuCyIwq0xzN/MovgdMGYj7WCgQhHhK7dSc=;
 b=HpiOlt+h8ytpD35GHwgJnQW49KRaWfFaRt+vV4Lg+Mfxa9mUxP3lBznn
 bRNV+g1OKL0xdXhXJMqvfB32GDnLVfy0yYVtYCobO3nQV8/t4pU0ql0cO
 P5aLGkMyZfGPDX3IgajdJxSNtL87F0u1CLbho7CfUvqwWDip4Gdo9IjwA
 6vjeS0MMKBaTl5mQRB78P53etT237MaAm7w8Ood9ZZevIwAFcrLLaq+uq
 fxIh0sCzfJ/qZ4FTFkNx1XPrcKJ+wzOGr0VKA76ASdpX+w0dFka1Gc4FX
 exBUzUzFKn2shvfXtT5tqAv+RxFKUOw4ro7zHgWox19d/GWJMRVue0gK8 g==;
X-CSE-ConnectionGUID: FpBydrbWSz+lpS54VJyiBw==
X-CSE-MsgGUID: Uclsz1WVSgCe5PtaL3MqUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5179104"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5179104"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:40:00 -0800
X-CSE-ConnectionGUID: WKRHvrXlR+y7u05ka2h4yQ==
X-CSE-MsgGUID: TaT09knXQEaNwQnkffKH7g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13394602"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 08:40:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:59 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 08:39:59 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.50) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 08:39:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lLNyylHt4QHRs1NrpmSKr528mdCx4NFplTi/QO3IESlGpxm7d2YHNwZu4VZidsEeUxBgkmJB1RuxHkqVxa6CZQ6UWHq0Q1aUiYYOmIyxnCIFc1J5GS3B7yN4bS2ttEMGqFmotrCWXc3AYbvRyH6RR8OXxTko+Nl/oe5GDo6Li+ZzSJNl/MMK3Jd9AOVTb6hVcRtT8QvNuI/JQ1Yn11eHJptMKSq0NdBxmrmO/8RNSEuQWNJwRIMQajNHrv7zcpISN6sbJERHyc2V3C0AyUfYkqf/Ef0tIexNxCHgNsCKJ/uqb1dlIDeIPYdlAkt65BHOuKAYpwl5oyUjH2OSabAmXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tJzSAIrUbfuCyIwq0xzN/MovgdMGYj7WCgQhHhK7dSc=;
 b=FegWR0cagjiaJJpzTv7jO/cH/2vwvtkVoBzLCJrdFZ38ib43203/fl1WqF13tKgzEF66feoSd/e7D+MjU4AbmrM0mehEfdueCfoAEBdfpXxClviZ6LkBf/4EG6OJ1g/xbSP8CTuPN6eYvCZKQDQOSwfxySO3OeJBF72OyGmK1W4LIHD+BBUK4yAJQx73T/xGJ0qL4z7WruhlB2alA5ldvxk8JEWmEe3ujAlSuOW/CcxtIT/Uvwj5r06rpY6m6i8ER/ZJrEaxE1EBb4uX10HKJWMlplLYosPBDt23jgV9qjVPEVpyyQZ/WeFLZpYm2hoS37Xh7acbeihGjKUR/0otcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9131.namprd11.prod.outlook.com (2603:10b6:208:55c::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 16:39:46 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 16:39:46 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <tejas.upadhyay@intel.com>, <zachary.mckevitt@oss.qualcomm.com>,
 <aravind.iddamsetty@linux.intel.com>, Jakub Kicinski <kuba@kernel.org>, "Raag
 Jadav" <raag.jadav@intel.com>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 "Rodrigo Vivi" <rodrigo.vivi@intel.com>
Subject: [PATCH v8 2/3] drm/ras: Add retired-pages node type
Date: Wed,  2 Dec 2026 10:00:59 -0500
Message-ID: <20261202150056.337399-7-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202150056.337399-5-rodrigo.vivi@intel.com>
References: <20261202150056.337399-5-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0234.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::29) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9131:EE_
X-MS-Office365-Filtering-Correlation-Id: 47becf99-53da-4ce3-d71f-08df5092dfab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|261026140227099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261022115727099003|261021135927099003|261021121427099003|261022075727099003|261022113327099003|261021130227099003|261026130827099003|261102130727099003|261102123227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|18002099003|22082099003|11063799006|261009221227099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: BoTPXkZ+uy6MsyMQ/aLcB32/MeBIwSDan+dlt7JV/2ghN2xzRUMLMwqPAqr2eBB2d+DcWBjskYejIdUcIXIzxCYBTWfhUPgSG8DhUlu+jzMLtk1IfFaEjBRJtSAl5TKWWST76LfJOqp6z3CR5Rih9QAB4tM9tJ1CIAycx0HIOM8179A2BFPwsYQGhd2zZBsDA/pLP+TxC742aH7RBEmCGDAaTe6eUXasFEWxdFtDYmM4iCQDpVxeMHkc78xECLVRcsGaCGKlLIEgGRwdwTboROwnHedQ40LviYapH0OgHU3fuu9D5gszT7QquDrsr6AeuxwCd6NXeyyBuT/u7IIusXXNJ4bzmGyiJXSiiL2Qygm6BdLsHsF37qa10eiyw7NxushoSmiOQJxqd/SVttCgWsm86tRwLO08hTI1dNBg53VBZmAg4c96vJ1o6BFFwHcCljd1knAQXEU4QERzmOdjJK5AZaKgsmtf9Y65WQIbBd7kXDAzH5jk8lJoiPbwbFJO2Sw7g/ZqNbEzXW5corY/tmsD9JaT0J5J1Nely6TMZNVvOXAY6/3yt3IxICIIvgy1vNGPjLU/Potp5guX2p1zs3y1mYLXtkynxzi5AB7Wr8nfG9ct6tXbHzSltxO+lw2LsSIYUZwjAjBRIBm2k/hoBVY87rKUVg0vASwFsPBXy0c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(261026140227099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261022115727099003)(261021135927099003)(261021121427099003)(261022075727099003)(261022113327099003)(261021130227099003)(261026130827099003)(261102130727099003)(261102123227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(261009221227099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?X0Lc92trez7Xfk9xQeZS1se/GAExV9TtWZcYo/B9aJeFRay1oxtqm73joKJT?=
 =?us-ascii?Q?n+XXkXHwyjeF5bqZG+UMrSVJKHN26Yqkn98TSbfCUfqHANMXI84KTwrPLFbr?=
 =?us-ascii?Q?zoEKKpO9H79XU24j/Es/TKgNGL5pA21E/oNl0d4mXpL84v2IqSLMBur7Tfqi?=
 =?us-ascii?Q?vv8hiIxJXii6OFzn3bq4NS9kYGBb0e11l2NnE0lJE7/o6KAKxOLXvNNmnQoW?=
 =?us-ascii?Q?fiwfu+k9MB654TlxwfHErdzrDUYUCZmzFHKx5ixYCpYmKYAbdLAlkUati4ds?=
 =?us-ascii?Q?a9RzuK+LtQjLfm69/eMyfAPXD3lmuuRLqqJ8VT8hl2qpTRcPpyiuhmatCu1i?=
 =?us-ascii?Q?wuOf12WmgU1ZIn2vE3zVZ9ZHtyvNJyD/CJRW72wkE/HUPBClgiRJX2zp1aGY?=
 =?us-ascii?Q?UlsufGXkiu7pCmzDet7SKPtzauoEyETT0TMTo6IRNn/0a9sNLAayDE24SHkn?=
 =?us-ascii?Q?PRHfchC3B2I7EZqSnZTUzcI9CYX/IkFRWpA5RqEvcVqLPPSicGb8GtXARcgG?=
 =?us-ascii?Q?CoOh0R4ca4+3al6o6YVCooXNszSQlnbbpTVLoNg9GWrloaXxKJBgUEfTyh1U?=
 =?us-ascii?Q?Vd36wYgoznPnw7MjrszwLE2cGx7xYNgIpRUmUCn2LKyl0i1YB229W3R3OoLr?=
 =?us-ascii?Q?rVTwpr0wQJ3ijQ9W+qmRVxLt32WxNWfJ0Gcu+tOMX5aCK6gKBKHH9soboWpC?=
 =?us-ascii?Q?c7bsV3cRAtvQXxueODbmfEXUnVYNSju6Bp2x4IYJImrPR4AOMHFucXBGjPpn?=
 =?us-ascii?Q?55Q2cQteSvhuBeXeR1hxm8+eFrdjSGEzZK7ZCReJCnhLPP7F9f0nPD5p7fnB?=
 =?us-ascii?Q?IcMWBEyW+SxJ61CzPglQXrQrK+oGXp4bxJ8VLk2e+kHPi4r2E23+mAsHSKlf?=
 =?us-ascii?Q?0ftgYvHe8uOEqFMwlJdS1RNOcMbTg2QramhMvvhj6YKAeyQzzEQKnG3C7K1D?=
 =?us-ascii?Q?Nkt1DLbtzAPaw8kzh+insh3hYxdW1KwGxrZW7wyg1OssYbc9FMc1l68wrCwK?=
 =?us-ascii?Q?Jnat9YZ9ME50wVInK8W4DdQkTxyfChjfFwgDJ28qMpHuR+kuuVwvbTOqaO8V?=
 =?us-ascii?Q?ELLvQ3skRrD1ROfBodkqAV1cAI9394TYd4k+1QFzYs6W5faUrt9HssNKNQYT?=
 =?us-ascii?Q?Y9mw2qU+YcctaO6P6cZl3TXFXBmkI1e9S+pYkFM0Las01uaP7lx6VHmsyNej?=
 =?us-ascii?Q?UhasLPqrQGR50mZ01sW4Nlv4kh4nWPJFIlUnonqQQWkxkIvA9PXBTHOnQ8hX?=
 =?us-ascii?Q?+fI+wb/8xRJ+sRlOOHv6FLn3gvYRcRW3kMpgvsU59H0IOPeKtYuP1/WwtIAq?=
 =?us-ascii?Q?2QdFXpRrAdzXDZnJbS7YVH0BGF08JfMwPbVNTgA+AXaORmi1ZOJrnunpkX8g?=
 =?us-ascii?Q?OO7y0rexzc4h3aiUJgOuLxEgWzE1+N7aQEHrm8S6TF+vnbt/l9FZQA0GsHB5?=
 =?us-ascii?Q?3QgVIfTpTyQSt26qjUp97F99RmG4kub8ats3lrVZny1wU72G+xx99OlBs7U1?=
 =?us-ascii?Q?pFleJtivqIIyTfocoJsdYaTK+tjVrtC/h3M1rdNnNuEyEKWsa1lfTUpcM4q8?=
 =?us-ascii?Q?f8wkPw5nRozHtxhNI9Xyesel8K6yDiPp++d3KQYTpNex+kEpYgmT3AjY7I/6?=
 =?us-ascii?Q?2opH2e/c4bqZkwzPv4mYe8xNxzad/H/AVVpvgL6oyE3ZYMHQAv8nwWOM13VX?=
 =?us-ascii?Q?tnDn8tHVlv9dknI3R5EJ7BdPxkcAWFwpJ6AU+KU81NJH/k9v1M/EWY61nJ+V?=
 =?us-ascii?Q?TbFT0PWPPA=3D=3D?=
X-Exchange-RoutingPolicyChecked: mjvZj1uaDeA5yHE4zR/3KNsOcdt2wK0fD8lammZ7TYMq+THQJuVWp3dgpExo4g3Ft+jJLKhS7z5XBrv4/PZPGEeMXVR9558uqlXLzVYhahgZDvLWG+19FB9mGDMkgSuUjrOjvGUDfs5grH0k1uPXcBGy4XALSEZXVXUOHJj0fvcnZnQaTIHyEPX1gdaWCRMLtogekKUiyx8pQzQnCCjBG62q75w7TI8deaUSgpw1OHFSYKQ5gjTiaP5jFB7FpawBzb7JPP7kvx1BCoHV/Mjk/JxiTY22gTr3tfqOC3ffLF0MAn6WkIcEg4Q7tJzGn6wqSwKgswae1h4X13GVIC6eZQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47becf99-53da-4ce3-d71f-08df5092dfab
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 16:39:46.0727 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B3407SFbdG0Ek34KeSA9k13YgTZWmD8SP3LHYEP1xhYIu+gY85/dWkhyf0dht0sVM9VEimhcWa7CqUzRt+TApw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9131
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Add a retired-pages node type to drm-ras so drivers can report the
memory pages they have taken out of service, with two operations:

 - get-retired-pages: dump one entry per page with its address, size
   and status (retired, pending or failed). The list is read once, when
   the dump starts.
 - get-retired-pages-info: return the maximum number of pages that can
   be retired.

v3 (Rodrigo+LLM):
 - Split the drm-ras core from the xe user.
 - Flatten the page attributes and name the node type retired-pages
   instead of retired-resources, avoiding the over-wrapping
   anti-pattern pointed out by Jakub: the type-specific nest and the
   resource-type enum are gone.
 - Use uint for address, size and max-pages, no pad (Jakub).
 - Start the status enum at 1.
 - Move max-pages to its own do operation instead of a leading dump
   entry.
 - Set NLM_F_DUMP_INTR from a driver generation counter.
 - Report unknown node IDs with NL_SET_BAD_ATTR.
 - Removed deprecated Assisted-by tag.

v4 (Rodrigo+LLM):
 - Check the dump consistency once a page message is filled (Sashiko),
   and on the final NLMSG_DONE (local Sashiko), so NLM_F_DUMP_INTR is
   not lost.
 - Make the error-counter operations reject other node types (Sashiko).
 - Hold a node reference in the new handlers (local Sashiko).
 - Rebase on the telemetry node type, moving the type check of its
   handlers into drm_ras_node_get().

v5 (Rodrigo+LLM):
 - Split the node and callback checks in the clear-error-counter doit,
   and write the new handlers like the error-counter ones, with
   put_node labels and an inline dump loop, for consistency (Riana).
 - Drop node-id from the dump entries (Riana).

v6 (Rodrigo+LLM):
 - Take a snapshot of the retired pages when the dump starts, instead of
   asking the driver for each page, so large lists are dumped in linear
   time. The snapshot is consistent, so NLM_F_DUMP_INTR and the
   generation counter are gone (Riana).
 - Move the type check of drm_ras_node_get() to its own patch (Riana).
 - Let drm-ras own the snapshot array, which drivers fill with
   drm_ras_retired_pages_add(), and do not sort it (Riana).
 - Pass the info to the driver in a struct, so it can grow, and drop
   node-id from the get-retired-pages-info reply (Riana).
 - Document each retired-page-status value, which also documents them
   in the uAPI header, and reword the max-pages and info docs (Riana).
 - Name the dump hooks pre/post like the other drm-ras ones, and use
   struct nlattr for the message headers (Riana).

v7 (Rodrigo+LLM):
 - Move the clear-error-counter split to the node type patch (Riana).

v8 (Rodrigo+LLM):
 - Document the retired-pages node type in drm-ras.rst (Riana).

Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Riana Tauro <riana.tauro@intel.com>
Cc: Raag Jadav <raag.jadav@intel.com>
Cc: Zack McKevitt <zachary.mckevitt@oss.qualcomm.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
Reviewed-by: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/gpu/drm-ras.rst            |  23 ++-
 Documentation/netlink/specs/drm_ras.yaml |  78 +++++++-
 drivers/gpu/drm/drm_ras.c                | 240 ++++++++++++++++++++++-
 drivers/gpu/drm/drm_ras_nl.c             |  26 +++
 drivers/gpu/drm/drm_ras_nl.h             |   6 +
 include/drm/drm_ras.h                    |  68 +++++++
 include/uapi/drm/drm_ras.h               |  34 +++-
 7 files changed, 468 insertions(+), 7 deletions(-)

diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
index c4ce24067d4b..edc2436c2ddc 100644
--- a/Documentation/gpu/drm-ras.rst
+++ b/Documentation/gpu/drm-ras.rst
@@ -30,7 +30,9 @@ Nodes
 =====
 
 Nodes are logical abstractions representing an error type or error source within
-the device. Currently, only error counter nodes is supported.
+the device. Each node has a type, such as error counter or retired pages.
+Retired-pages nodes list the memory pages that the device has taken out of
+service, with their address, size and status.
 
 Drivers are responsible for registering and unregistering nodes via the
 `drm_ras_node_register()` and `drm_ras_node_unregister()` APIs.
@@ -61,6 +63,10 @@ User space tools can:
   ``node-id`` and ``error-id`` as parameters.
 * Set specific error counter threshold with the ``set-error-threshold`` command, using
   ``node-id``, ``error-id`` and ``error-threshold`` as parameters.
+* List the retired pages of a node with the ``get-retired-pages`` command, using
+  ``node-id`` as a parameter.
+* Query the maximum number of pages a node can retire with the
+  ``get-retired-pages-info`` command, using ``node-id`` as a parameter.
 
 YAML-based Interface
 --------------------
@@ -150,3 +156,18 @@ Example: Set error threshold of a given counter
 
     sudo ynl --family drm_ras --do set-error-threshold --json '{"node-id":0, "error-id":1, "error-threshold":8}'
     None
+
+Example: List the retired pages of a given node
+
+.. code-block:: bash
+
+    sudo ynl --family drm_ras --dump get-retired-pages --json '{"node-id":2}'
+    [{'address': 12806983680, 'size': 4096, 'status': 'retired'},
+     {'address': 12806987776, 'size': 4096, 'status': 'retired'}]
+
+Example: Query the maximum number of retired pages of a given node
+
+.. code-block:: bash
+
+    sudo ynl --family drm_ras --do get-retired-pages-info --json '{"node-id":2}'
+    {'max-pages': 64}
diff --git a/Documentation/netlink/specs/drm_ras.yaml b/Documentation/netlink/specs/drm_ras.yaml
index 0f1ceb705d3d..7cab42685568 100644
--- a/Documentation/netlink/specs/drm_ras.yaml
+++ b/Documentation/netlink/specs/drm_ras.yaml
@@ -16,16 +16,33 @@ definitions:
     type: enum
     name: node-type
     value-start: 1
-    entries: [error-counter, telemetry]
+    entries: [error-counter, telemetry, retired-pages]
     doc: >-
          Type of the node. The error-counter nodes expose reliability counters
-         for a hardware/software component, and telemetry nodes expose an
-         interface for reading and writing telemetry values to a device.
+         for a hardware/software component, telemetry nodes expose an
+         interface for reading and writing telemetry values to a device, and
+         retired-pages nodes list the memory pages that have been taken out
+         of service.
   -
     type: flags
     name: telemetry-field-mode
     entries: [read, write]
     doc: Bitmask of access modes supported by a telemetry field.
+  -
+    type: enum
+    name: retired-page-status
+    value-start: 1
+    doc: Status of a retired page.
+    entries:
+      -
+        name: retired
+        doc: The page is reserved and out of service.
+      -
+        name: pending
+        doc: The retirement is queued, but the reservation is not complete yet.
+      -
+        name: failed
+        doc: The reservation failed, and the page may still be in use.
 
 attribute-sets:
   -
@@ -140,6 +157,30 @@ attribute-sets:
         doc: >-
              Bitmask of access modes (read/write) supported by the
              telemetry field.
+  -
+    name: retired-page-attrs
+    attributes:
+      -
+        name: node-id
+        type: u32
+        doc: Node ID targeted by this retired pages operation.
+      -
+        name: address
+        type: uint
+        doc: Device address of the retired page.
+      -
+        name: size
+        type: uint
+        doc: Size of the retired page in bytes.
+      -
+        name: status
+        type: u32
+        doc: Retirement status of the page.
+        enum: retired-page-status
+      -
+        name: max-pages
+        type: uint
+        doc: Maximum number of pages that can be retired.
 
 operations:
   list:
@@ -287,6 +328,37 @@ operations:
             - field
             - field-name
             - mode
+    -
+      name: get-retired-pages
+      doc: >-
+           Retrieve the pages retired on a retired-pages node, one entry per
+           page. The list is read once, when the dump starts.
+      attribute-set: retired-page-attrs
+      flags: [admin-perm]
+      dump:
+        pre: drm-ras-nl-pre-retired-pages
+        post: drm-ras-nl-post-retired-pages
+        request:
+          attributes:
+            - node-id
+        reply:
+          attributes:
+            - address
+            - size
+            - status
+    -
+      name: get-retired-pages-info
+      doc: >-
+           Retrieve the retired pages info of a retired-pages node.
+      attribute-set: retired-page-attrs
+      flags: [admin-perm]
+      do:
+        request:
+          attributes:
+            - node-id
+        reply:
+          attributes:
+            - max-pages
 
 mcast-groups:
   list:
diff --git a/drivers/gpu/drm/drm_ras.c b/drivers/gpu/drm/drm_ras.c
index c9707d69611d..618b6a44c95b 100644
--- a/drivers/gpu/drm/drm_ras.c
+++ b/drivers/gpu/drm/drm_ras.c
@@ -69,6 +69,14 @@
  *     Each field contains the uAPI defined enum string, its numerical value,
  *     and its mode bitmask, which encodes read/write capabilities.
  *
+ * 11. GET_RETIRED_PAGES: Dump the retired pages of a given node.
+ *     Userspace must provide Node ID.
+ *     Returns one entry per page with its address, size and status.
+ *
+ * 12. GET_RETIRED_PAGES_INFO: Get the retired pages info of a given node.
+ *     Userspace must provide Node ID.
+ *     Returns the maximum number of pages that can be retired.
+ *
  * Node registration:
  *
  * - drm_ras_node_register(): Registers a new node and assigns
@@ -121,6 +129,13 @@
  *     + The driver can optionally provide a pre_doit callback, telemetry_pre(),
  *       to enforce permissions checks on telemetry operations.
  *
+ * - RETIRED_PAGES:
+ *     + The driver must implement the query_retired_pages() callback, adding
+ *       each retired page of the node to the snapshot of the dump with
+ *       drm_ras_retired_pages_add().
+ *     + The driver can implement query_retired_pages_info() to report the
+ *       maximum number of pages that can be retired.
+ *
  * Netlink handlers:
  *
  * - drm_ras_nl_list_nodes_dumpit(): Implements the LIST_NODES
@@ -147,10 +162,26 @@
  * - drm_ras_nl_telemetry_list_fields_dumpit(): Implements the TELEMETRY_LIST_FIELDS
  *   dumpit operation, enumerating all telemetry fields and their supported
  *   access modes for a telemetry node.
+ * - drm_ras_nl_pre_retired_pages(): GET_RETIRED_PAGES dump start operation,
+ *   taking a snapshot of the retired pages of a specific node.
+ * - drm_ras_nl_get_retired_pages_dumpit(): Implements the GET_RETIRED_PAGES dumpit
+ *   operation, listing the retired pages of the snapshot.
+ * - drm_ras_nl_post_retired_pages(): GET_RETIRED_PAGES dump done operation,
+ *   freeing the snapshot.
+ * - drm_ras_nl_get_retired_pages_info_doit(): Implements the GET_RETIRED_PAGES_INFO
+ *   doit operation, fetching the retired pages info of a specific node.
  */
 
 static DEFINE_XARRAY_ALLOC(drm_ras_xa);
 
+/* State of a GET_RETIRED_PAGES dump */
+struct drm_ras_retired_pages_ctx {
+	/* Snapshot of the retired pages, taken when the dump starts */
+	struct drm_ras_retired_pages snapshot;
+	/* Index of the next page of @snapshot to dump */
+	u32 next;
+};
+
 /*
  * Per-command netlink context. Overlaid on the callback storage (cb->ctx) for
  * dumps and on genl_info (info->ctx) for doits. @node pins the node targeted by
@@ -162,6 +193,8 @@ struct drm_ras_ctx {
 	unsigned long restart;
 	/* Node targeted by a telemetry get/set doit */
 	struct drm_ras_node *node;
+	/* State of a retired pages dump */
+	struct drm_ras_retired_pages_ctx retired;
 };
 
 static_assert(sizeof(struct drm_ras_ctx) <= NETLINK_CTX_SIZE);
@@ -789,6 +822,208 @@ int drm_ras_nl_set_error_threshold_doit(struct sk_buff *skb, struct genl_info *i
 	return ret;
 }
 
+static struct drm_ras_node *get_retired_pages_node(const struct genl_info *info)
+{
+	struct nlattr *attr = info->attrs[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID];
+	struct drm_ras_node *node;
+
+	node = drm_ras_node_get(nla_get_u32(attr), DRM_RAS_NODE_TYPE_RETIRED_PAGES);
+	if (!node)
+		NL_SET_BAD_ATTR(info->extack, attr);
+
+	return node;
+}
+
+static int msg_put_retired_page(struct sk_buff *msg,
+				const struct drm_ras_retired_page *page)
+{
+	int ret;
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS, page->address);
+	if (ret)
+		return ret;
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE, page->size);
+	if (ret)
+		return ret;
+
+	return nla_put_u32(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS, page->status);
+}
+
+/**
+ * drm_ras_retired_pages_add() - Add a page to a retired pages snapshot
+ * @list: Snapshot passed to the query_retired_pages() callback
+ * @page: Retired page to add
+ *
+ * Return: 0 on success, or -ENOMEM if @list cannot grow.
+ */
+int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+			      const struct drm_ras_retired_page *page)
+{
+	struct drm_ras_retired_page *pages;
+	u32 capacity;
+
+	if (list->count == list->capacity) {
+		capacity = max(16U, 2 * list->capacity);
+		pages = kvrealloc(list->pages, array_size(capacity, sizeof(*pages)), GFP_KERNEL);
+		if (!pages)
+			return -ENOMEM;
+
+		list->pages = pages;
+		list->capacity = capacity;
+	}
+
+	list->pages[list->count++] = *page;
+
+	return 0;
+}
+EXPORT_SYMBOL(drm_ras_retired_pages_add);
+
+/**
+ * drm_ras_nl_pre_retired_pages() - Take a snapshot of the retired pages
+ * @cb: Callback context for multi-part dumps
+ *
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb)
+{
+	const struct genl_info *info = genl_info_dump(cb);
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+	struct drm_ras_node *node;
+	int ret;
+
+	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
+		return -EINVAL;
+
+	node = get_retired_pages_node(info);
+	if (!node)
+		return -ENOENT;
+
+	ret = node->query_retired_pages(node, &ctx->retired.snapshot);
+	drm_ras_node_put(node);
+	if (ret)
+		kvfree(ctx->retired.snapshot.pages);
+
+	return ret;
+}
+
+/**
+ * drm_ras_nl_get_retired_pages_dumpit() - Dump the retired pages of a node
+ * @skb: Netlink message buffer
+ * @cb: Callback context for multi-part dumps
+ *
+ * Appends one message per retired page of the snapshot. The dump resumes from
+ * the next page after a buffer overflow.
+ *
+ * Return: 0 if all pages fit in @skb, -EMSGSIZE if the buffer filled up
+ *         (requires multi-part continuation), or a negative error code on
+ *         failure.
+ */
+int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
+					struct netlink_callback *cb)
+{
+	const struct genl_info *info = genl_info_dump(cb);
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+	struct nlattr *hdr;
+	int ret = 0;
+
+	for (; ctx->retired.next < ctx->retired.snapshot.count; ctx->retired.next++) {
+		hdr = genlmsg_iput(skb, info);
+		if (!hdr) {
+			ret = -EMSGSIZE;
+			break;
+		}
+
+		ret = msg_put_retired_page(skb, &ctx->retired.snapshot.pages[ctx->retired.next]);
+		if (ret) {
+			genlmsg_cancel(skb, hdr);
+			break;
+		}
+
+		genlmsg_end(skb, hdr);
+	}
+
+	return ret;
+}
+
+/**
+ * drm_ras_nl_post_retired_pages() - Free the retired pages snapshot
+ * @cb: Callback context for multi-part dumps
+ *
+ * Return: 0.
+ */
+int drm_ras_nl_post_retired_pages(struct netlink_callback *cb)
+{
+	struct drm_ras_ctx *ctx = (void *)cb->ctx;
+
+	kvfree(ctx->retired.snapshot.pages);
+
+	return 0;
+}
+
+/**
+ * drm_ras_nl_get_retired_pages_info_doit() - Query the retired pages info of a node
+ * @skb: Netlink message buffer
+ * @info: Generic Netlink info containing attributes of the request
+ *
+ * Return: 0 on success, or negative errno on failure.
+ */
+int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
+					   struct genl_info *info)
+{
+	struct drm_ras_retired_pages_info pages_info = {};
+	struct drm_ras_node *node;
+	struct sk_buff *msg;
+	struct nlattr *hdr;
+	int ret;
+
+	if (!info->attrs || GENL_REQ_ATTR_CHECK(info, DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID))
+		return -EINVAL;
+
+	node = get_retired_pages_node(info);
+	if (!node)
+		return -ENOENT;
+
+	if (!node->query_retired_pages_info) {
+		ret = -EOPNOTSUPP;
+		goto put_node;
+	}
+
+	ret = node->query_retired_pages_info(node, &pages_info);
+	if (ret)
+		goto put_node;
+
+	msg = genlmsg_new(NLMSG_GOODSIZE, GFP_KERNEL);
+	if (!msg) {
+		ret = -ENOMEM;
+		goto put_node;
+	}
+
+	hdr = genlmsg_iput(msg, info);
+	if (!hdr) {
+		ret = -EMSGSIZE;
+		goto free_msg;
+	}
+
+	ret = nla_put_uint(msg, DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES, pages_info.max_pages);
+	if (ret)
+		goto cancel_msg;
+
+	genlmsg_end(msg, hdr);
+
+	drm_ras_node_put(node);
+
+	return genlmsg_reply(msg, info);
+
+cancel_msg:
+	genlmsg_cancel(msg, hdr);
+free_msg:
+	nlmsg_free(msg);
+put_node:
+	drm_ras_node_put(node);
+	return ret;
+}
+
 /**
  * drm_ras_nl_pre_telemetry - Look up the telemetry node and enforce permissions
  * @ops: Generic netlink operations
@@ -1106,7 +1341,6 @@ int drm_ras_node_register(struct drm_ras_node *node)
 	if (!node->device_name || !node->node_name)
 		return -EINVAL;
 
-	/* Currently, only Error Counter and Telemetry endpoints are supported */
 	switch (node->type) {
 	case DRM_RAS_NODE_TYPE_ERROR_COUNTER:
 		/* Mandatory entries for Error Counter Node */
@@ -1118,6 +1352,10 @@ int drm_ras_node_register(struct drm_ras_node *node)
 		if (!node->telemetry_get || !node->telemetry_fields)
 			return -EINVAL;
 		break;
+	case DRM_RAS_NODE_TYPE_RETIRED_PAGES:
+		if (!node->query_retired_pages)
+			return -EINVAL;
+		break;
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/gpu/drm/drm_ras_nl.c b/drivers/gpu/drm/drm_ras_nl.c
index 589c6445eff7..3fadd8742760 100644
--- a/drivers/gpu/drm/drm_ras_nl.c
+++ b/drivers/gpu/drm/drm_ras_nl.c
@@ -59,6 +59,16 @@ static const struct nla_policy drm_ras_telemetry_list_fields_nl_policy[DRM_RAS_A
 	[DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID] = { .type = NLA_U32, },
 };
 
+/* DRM_RAS_CMD_GET_RETIRED_PAGES - dump */
+static const struct nla_policy drm_ras_get_retired_pages_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
+	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
+};
+
+/* DRM_RAS_CMD_GET_RETIRED_PAGES_INFO - do */
+static const struct nla_policy drm_ras_get_retired_pages_info_nl_policy[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID + 1] = {
+	[DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID] = { .type = NLA_U32, },
+};
+
 /* Ops table for drm_ras */
 static const struct genl_split_ops drm_ras_nl_ops[] = {
 	{
@@ -126,6 +136,22 @@ static const struct genl_split_ops drm_ras_nl_ops[] = {
 		.maxattr	= DRM_RAS_A_TELEMETRY_ATTRS_NODE_ID,
 		.flags		= GENL_CMD_CAP_DUMP,
 	},
+	{
+		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES,
+		.start		= drm_ras_nl_pre_retired_pages,
+		.dumpit		= drm_ras_nl_get_retired_pages_dumpit,
+		.done		= drm_ras_nl_post_retired_pages,
+		.policy		= drm_ras_get_retired_pages_nl_policy,
+		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
+		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DUMP,
+	},
+	{
+		.cmd		= DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
+		.doit		= drm_ras_nl_get_retired_pages_info_doit,
+		.policy		= drm_ras_get_retired_pages_info_nl_policy,
+		.maxattr	= DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID,
+		.flags		= GENL_ADMIN_PERM | GENL_CMD_CAP_DO,
+	},
 };
 
 static const struct genl_multicast_group drm_ras_nl_mcgrps[] = {
diff --git a/drivers/gpu/drm/drm_ras_nl.h b/drivers/gpu/drm/drm_ras_nl.h
index 7a1cba70fd50..9d6c43279eb1 100644
--- a/drivers/gpu/drm/drm_ras_nl.h
+++ b/drivers/gpu/drm/drm_ras_nl.h
@@ -17,6 +17,8 @@ int drm_ras_nl_pre_telemetry(const struct genl_split_ops *ops,
 void
 drm_ras_nl_post_telemetry(const struct genl_split_ops *ops,
 			  struct sk_buff *skb, struct genl_info *info);
+int drm_ras_nl_pre_retired_pages(struct netlink_callback *cb);
+int drm_ras_nl_post_retired_pages(struct netlink_callback *cb);
 
 int drm_ras_nl_list_nodes_dumpit(struct sk_buff *skb,
 				 struct netlink_callback *cb);
@@ -34,6 +36,10 @@ int drm_ras_nl_telemetry_get_doit(struct sk_buff *skb, struct genl_info *info);
 int drm_ras_nl_telemetry_set_doit(struct sk_buff *skb, struct genl_info *info);
 int drm_ras_nl_telemetry_list_fields_dumpit(struct sk_buff *skb,
 					    struct netlink_callback *cb);
+int drm_ras_nl_get_retired_pages_dumpit(struct sk_buff *skb,
+					struct netlink_callback *cb);
+int drm_ras_nl_get_retired_pages_info_doit(struct sk_buff *skb,
+					   struct genl_info *info);
 
 enum {
 	DRM_RAS_NLGRP_ERROR_REPORT,
diff --git a/include/drm/drm_ras.h b/include/drm/drm_ras.h
index 76bdcc6f96a5..26bc9006f0d7 100644
--- a/include/drm/drm_ras.h
+++ b/include/drm/drm_ras.h
@@ -28,6 +28,41 @@ struct drm_ras_telemetry_field {
 	u32 mode;
 };
 
+/**
+ * struct drm_ras_retired_page - A retired page reported by a driver
+ */
+struct drm_ras_retired_page {
+	/** @address: Device address of the page. */
+	u64 address;
+	/** @size: Size of the page in bytes. */
+	u64 size;
+	/** @status: Retirement status (enum drm_ras_retired_page_status). */
+	enum drm_ras_retired_page_status status;
+};
+
+/**
+ * struct drm_ras_retired_pages - A snapshot of the retired pages of a node
+ *
+ * Owned by drm-ras. Drivers only add pages to it with
+ * drm_ras_retired_pages_add().
+ */
+struct drm_ras_retired_pages {
+	/** @pages: Array of the retired pages. */
+	struct drm_ras_retired_page *pages;
+	/** @count: Number of pages in @pages. */
+	u32 count;
+	/** @capacity: Number of pages @pages can hold. */
+	u32 capacity;
+};
+
+/**
+ * struct drm_ras_retired_pages_info - Retired pages info of a node
+ */
+struct drm_ras_retired_pages_info {
+	/** @max_pages: Maximum number of pages that can be retired. */
+	u64 max_pages;
+};
+
 /**
  * struct drm_ras_node - A DRM RAS Node
  */
@@ -184,6 +219,34 @@ struct drm_ras_node {
 	int (*telemetry_set)(struct drm_ras_node *ep, u64 *field, s64 *value,
 			     s64 *status);
 
+	/* Retired-Pages Related Callbacks */
+
+	/**
+	 * @query_retired_pages:
+	 *
+	 * This callback is used by drm-ras to take a snapshot of the retired
+	 * pages of a node. It must add each retired page of the node to @list
+	 * with drm_ras_retired_pages_add().
+	 *
+	 * The @query_retired_pages is a mandatory callback for
+	 * retired_pages_node.
+	 *
+	 * Returns: 0 on success, negative error code on failure.
+	 */
+	int (*query_retired_pages)(struct drm_ras_node *node,
+				   struct drm_ras_retired_pages *list);
+
+	/**
+	 * @query_retired_pages_info:
+	 *
+	 * This callback is used by drm-ras to query the retired pages info of a
+	 * node.
+	 *
+	 * Returns: 0 on success, negative error code on failure.
+	 */
+	int (*query_retired_pages_info)(struct drm_ras_node *node,
+					struct drm_ras_retired_pages_info *info);
+
 	/** @priv: Driver private data */
 	void *priv;
 
@@ -209,12 +272,17 @@ int drm_ras_node_register(struct drm_ras_node *node);
 void drm_ras_node_unregister(struct drm_ras_node *node);
 int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id, const char *error_name,
 			   u32 value);
+int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+			      const struct drm_ras_retired_page *page);
 #else
 static inline int drm_ras_node_register(struct drm_ras_node *node) { return 0; }
 static inline void drm_ras_node_unregister(struct drm_ras_node *node) { }
 static inline int drm_ras_nl_error_event(struct drm_ras_node *node, u32 error_id,
 					 const char *error_name, u32 value)
 { return 0; }
+static inline int drm_ras_retired_pages_add(struct drm_ras_retired_pages *list,
+					    const struct drm_ras_retired_page *page)
+{ return 0; }
 #endif
 
 #endif
diff --git a/include/uapi/drm/drm_ras.h b/include/uapi/drm/drm_ras.h
index 56e0588af5d5..834741da2459 100644
--- a/include/uapi/drm/drm_ras.h
+++ b/include/uapi/drm/drm_ras.h
@@ -12,12 +12,14 @@
 
 /*
  * Type of the node. The error-counter nodes expose reliability counters for a
- * hardware/software component, and telemetry nodes expose an interface for
- * reading and writing telemetry values to a device.
+ * hardware/software component, telemetry nodes expose an interface for reading
+ * and writing telemetry values to a device, and retired-pages nodes list the
+ * memory pages that have been taken out of service.
  */
 enum drm_ras_node_type {
 	DRM_RAS_NODE_TYPE_ERROR_COUNTER = 1,
 	DRM_RAS_NODE_TYPE_TELEMETRY,
+	DRM_RAS_NODE_TYPE_RETIRED_PAGES,
 };
 
 /*
@@ -28,6 +30,21 @@ enum drm_ras_telemetry_field_mode {
 	DRM_RAS_TELEMETRY_FIELD_MODE_WRITE = 2,
 };
 
+/**
+ * enum drm_ras_retired_page_status - Status of a retired page.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_RETIRED: The page is reserved and out of
+ *   service.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_PENDING: The retirement is queued, but the
+ *   reservation is not complete yet.
+ * @DRM_RAS_RETIRED_PAGE_STATUS_FAILED: The reservation failed, and the page
+ *   may still be in use.
+ */
+enum drm_ras_retired_page_status {
+	DRM_RAS_RETIRED_PAGE_STATUS_RETIRED = 1,
+	DRM_RAS_RETIRED_PAGE_STATUS_PENDING,
+	DRM_RAS_RETIRED_PAGE_STATUS_FAILED,
+};
+
 enum {
 	DRM_RAS_A_NODE_ATTRS_NODE_ID = 1,
 	DRM_RAS_A_NODE_ATTRS_DEVICE_NAME,
@@ -73,6 +90,17 @@ enum {
 	DRM_RAS_A_TELEMETRY_ATTRS_MAX = (__DRM_RAS_A_TELEMETRY_ATTRS_MAX - 1)
 };
 
+enum {
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_NODE_ID = 1,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_ADDRESS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_SIZE,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_STATUS,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX_PAGES,
+
+	__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX,
+	DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX = (__DRM_RAS_A_RETIRED_PAGE_ATTRS_MAX - 1)
+};
+
 enum {
 	DRM_RAS_CMD_LIST_NODES = 1,
 	DRM_RAS_CMD_GET_ERROR_COUNTER,
@@ -83,6 +111,8 @@ enum {
 	DRM_RAS_CMD_TELEMETRY_GET,
 	DRM_RAS_CMD_TELEMETRY_SET,
 	DRM_RAS_CMD_TELEMETRY_LIST_FIELDS,
+	DRM_RAS_CMD_GET_RETIRED_PAGES,
+	DRM_RAS_CMD_GET_RETIRED_PAGES_INFO,
 
 	__DRM_RAS_CMD_MAX,
 	DRM_RAS_CMD_MAX = (__DRM_RAS_CMD_MAX - 1)
-- 
2.56.0

