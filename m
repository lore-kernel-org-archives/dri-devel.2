Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 544C2606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 22:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DXKT1uf8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A29AC112726;
	Wed,  9 Dec 2026 22:40:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A9DC011273C;
 Wed,  9 Dec 2026 22:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856034; x=1828392034;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=W5HT7poHdbITawNQe2JF30T7Vt1u5FgpJrlnNoUts1g=;
 b=DXKT1uf8CHwaWHxgz8kvl5dqNZGYljGsqzXNoJItwwZ9FS8lbVdaTllb
 RRaiAFESPF+ZjjN2VU3MfT3DZzfV20GTXrE0MdAs5z5s2WD8KfUfk4EMm
 y7yOhIbkxmAR6GKYe6DYnGHvnyrjuzMV71ZtHcCyfTkxE7NEjBpfuAEaW
 3+y60IVz+BFQs9K1/kByYXwq/jXY5l6E0xIFdG/3g75aDXf0T+gmmKyPS
 jMzFl6JUai2ELYpD0iy2cfNxrSO7epmEeIpgvuYcGLT1hQ0Ay54TSCIoO
 absYScjNY6MoxbhAZtxg635gxlDRlb3th11PnJaLYzgefSnzkrlqnCcPq w==;
X-CSE-ConnectionGUID: f+HRMM4nS++wJBfFl/2O5A==
X-CSE-MsgGUID: AeeLaW7jT62vWP/Ubf1BlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5761442"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5761442"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:29 -0800
X-CSE-ConnectionGUID: vIWp6v4uT6q2I+YSOmR/gQ==
X-CSE-MsgGUID: ZO1Eo7GHSamPus9PqjhVGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15226401"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:40:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:40:28 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:40:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vHZ3fc7L4mcwbkNyV51UgGUzxC5W28NOu5X1wULVaMkQh+4Wfv5snIou0RgPEVnPP4a86Omz9f/lhlk7g8u/5u34X4AbTk6xq8qHJZ0uwHEan/oVV9kDV70LyLceBcVt6IVSoD2NWtmY2Vzy1RNAU/IxHWzYZAdEu4MaQzlrtWLwYxkD6InMF1G9WQANogaUWxSKKOFEsiVavtHq3dgrTB4Wj7xVX8UrmUCiLn18L5qAfXRVLTphsLXORW8u8h4U0wuhvS0w9NAUwRhyJMpH7ZReCTyegrdrCDbS85AQv59OO1+9glDP17UmlLzTGMpHmSmJxH5Yup2tOHtnEeOEiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W5HT7poHdbITawNQe2JF30T7Vt1u5FgpJrlnNoUts1g=;
 b=eXXjb1XvhVAOuQn4VMI6SEaZXooXr22MAd8wI1l4J2zOUHpNoJDPxgl5RwN/KShdGpZpP3mI3W38IC/88XjGmprD0ijicaJqO78RWlU48VdHDkmhk4zQxtTa/2gqDoBnL1kBPoawKhIejWBp+FByXx64Lw8GkLyKRXGZcOx8JqstBFi/iEq2xF1wbNWjl43co6ovEFCVnjArx5xw44C7M6F3vqORdIXgELgIFwT/iFRg03nVrxJr6htcZsggHD/gtXQnL8K5KC5yNU/ZeCQ0JhTCRuekLzbXaxSwZBv5J5VBf/x0+pYAnYu/1HcQ3d9woEDh1wUj54zun497Tf4x1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:40:21 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:40:20 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <dri-devel@lists.freedesktop.org>, <tapani.palli@intel.com>,
 <lionel.g.landwerlin@intel.com>, <jose.souza@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>
Subject: [PATCH 3/3] drm/xe/tests: Check the workaround names
Date: Wed,  9 Dec 2026 17:40:08 -0500
Message-ID: <d771e3cc92e5eb5f2d55af2053a8270a377bf7b5.1796855765.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796855765.git.rodrigo.vivi@intel.com>
References: <cover.1796855765.git.rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0293.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::28) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: f7794d98-319b-444d-313c-08df56456788
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009221227099003|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|260925021311599003|261102130727099003|260925022911599003|260925021911599003|56012099006|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: J2N8OmgeaujRMPldCCkCxyAGtDOV08gfh/g41p2wd/yB6Q/J98KJcBgVb4+t3/fC3GdpKFzKScQrDifdPwnCs3srzOwNC5/lcpbsvigItBNHudnGLFLYffEsPWHGjjjsxXTQM6uTFVjmb7+R1IeBe4gpSZ2Pa5nnNq1LDgLvK6jX3I2tC12OOOWIn3z4XPpzP8dgnJuTq5iXA6zIcrR2nNMWXXvB3t9YujDTh4v4XwIw5INWFPQkzlkfvFXKKTL2yaKtcpJ5g9AQAW8lXezsjO0YCJyOB+277lgALcrrU2XCi5cOjejyjSL98wOsircd4D3pkrvMFYoHj/C0ZtUdohAdE7grv3DM/iYxzMLW4me/Nji6MCVrKa2lwxW8Xwspb2nddv/Ac401wxMxRGYEayudj8VuIIsb0jf+SNvrXH9derzmysF73nZDqVH+zlYtEf1AXrvRLyXC2JxmY9PPz7LscY6kYTS2PaLHQ9khMHKtmcUvrU8G7U9B6J0s7T0RiGTjdbBh/PQ4JSxFuICfQP+kKoTUNzM7fYmRPnrYZaUigBXejbT/Uqo5D9LNv8sQRwU5PAJPpIUVanjeAY719p3sjVksMglzyrKtwUkXnB4q0vW9El9aCQxakhCIVgE/Srz9BgTDwq2zmodZtH57f3Gqp6O7ZZqRJMuM4rp4wJs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(260925021311599003)(261102130727099003)(260925022911599003)(260925021911599003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yXjLiPt5UubnY3Sn5xG9ap71tnOKzaIF9vtASaHQANyIQcm4PuaQ6Iessk/G?=
 =?us-ascii?Q?GouQHd4UV3gYR/0yKO8V0Jt2Pz9ZInqsie+UbOEPt2acujF2rvydsBj0aYOt?=
 =?us-ascii?Q?nfhctpelrYt7TSXLfX5GJ5P7qPD8g4XcaPKFaRRH6wl8ZSPufcxQa/zo5w4O?=
 =?us-ascii?Q?h1O4PVYqueQMtEJrCJcb61sYMJ/dxUgV+J3hkdGdBxW5uI/92X8mHoA/4IpQ?=
 =?us-ascii?Q?o8xzNapNcu9ytoxCVDN0eD9IFks8pvAbNCmSuSvpz/JPMcl2OMezUP4eO95P?=
 =?us-ascii?Q?HJPhy9rXAtNszed1x4dt1ZBuyygkA2aa/gCvGoemw8nGUXXVaGVXDwzcLdCX?=
 =?us-ascii?Q?NdI1e+63KWALG8eUXNMzo2kMuyrIm2KG7GLuWViqejrMvAM6g0YB1/N0eyo/?=
 =?us-ascii?Q?K3s+AN4jNRIrW1EI7xSS9E1kVbHAExegiF0tyx4gQQhRoG9LYfYgbnaIjwLR?=
 =?us-ascii?Q?B6iQ39dEM38OjMYxelUTxck4ufkpZ4dx3FPNo5YABwDrnQm/x9vlJ2wODqGp?=
 =?us-ascii?Q?jnoHGCbr6LaEKHqCF+0Lu1q8A31LmTFeepOGRWDT8OdpdxneMIIuI+ciwIq1?=
 =?us-ascii?Q?kd8kzkjmuhxTEbin4IhE7N+2BerRjQAog53vA8wn/rynzhbXYYOeTlnWto81?=
 =?us-ascii?Q?P2DLbbdT9OgDlLk31WcDIE3aH5PftB/AN4l47UpXV+pVKoUqbTlMTdZUrlC1?=
 =?us-ascii?Q?nSkVeksyh2oOb5jBqJOjEOKSuWOrIRk9uNQbvi+7mueZg9g/KK8V37DMwsch?=
 =?us-ascii?Q?8Juv1Oq1WZmxkXsX9ZU4MbJpk+RfGcV+DSv0j80HYXmWEqYCyqn66cS2PCk3?=
 =?us-ascii?Q?pViosNDXA4qOL+npIJdmFBEIHyPy+ulgKNB9I5BEqRYzLiBo34x5vnWFkHvD?=
 =?us-ascii?Q?RCMJmKEysvq+4p5wDq1uuXaFYQS0V1whqV+3iOWTeP3jBIZJisgaPNwHQr1s?=
 =?us-ascii?Q?GiNEOBdx9dVPgrSdg2tARzY2zesRgNEI6eRIV/mHWRol+V3PTez8s9qv8PN9?=
 =?us-ascii?Q?InI5R4g2zzqB+XoNCMBWuqx4b39FlmZ1BpntjlSIeXDYSn9LHDlzv8LzVE3S?=
 =?us-ascii?Q?aiaMoMzZQUAMZAPhlnLbN6KGOzRb9qQLAcRAhGevk2aY6E9dSc/faVHQjcNi?=
 =?us-ascii?Q?pLLxG6P8KQisD6SdCzT/VHDo2mWvCbgUFHaFhrnSOAv48dCRPJs7Igy5Pl8k?=
 =?us-ascii?Q?R95ixYgttXaLY9mce9UYNlv7xCcJs4z37h5U00dJHoz8CbkC5qyW6Ph/snK4?=
 =?us-ascii?Q?KbYcJuvoeSKVssLowK52jcVwTpXkE/9+jW7BVzQ/qyQb6acoGjrq7KnuLdP4?=
 =?us-ascii?Q?pd6YatJ/MVPOlOubu3AGTjMmFFxlWHaktZwS+/4+2FHq0IsAWU1v7e4PHQSW?=
 =?us-ascii?Q?qZLyYiEIZ1xMiLDEeLZzOMr+iymFn0ueAeZIGBU4oij0M4C3vFPZ9AcRgTwR?=
 =?us-ascii?Q?npLCi7ZXALcjaK6P9uT3nRE2/aqlU88K6pz5OFMQKgwXkJ0oIzLSZxeW/vq9?=
 =?us-ascii?Q?KgMTLRDjtgDdcKQsIlWD533IhftyJmRHOnHbAvI0asV+yzje9lY8lGY+hVfu?=
 =?us-ascii?Q?nHX5gyDH33nHmpWnhdYYDC+iy/DcHoI8+O9DVTceuN5JuU0p9hCB5BI0tQ+7?=
 =?us-ascii?Q?4TuQ0wHpe3D/UFqLANyLXnpLpJ0afh2O+Z6RJ6B3bjw/BXOW4ikYxZBOpjFN?=
 =?us-ascii?Q?WyiCvHLhjPRoYTmpyzYMsmjs7OwmhpgkWlZJRVwBYml1Ikrth2hO3AO/TJKx?=
 =?us-ascii?Q?fCzTPeAHqg=3D=3D?=
X-Exchange-RoutingPolicyChecked: dMFgULQtaAdCBGRInkDSmpyFqeCSDptHmEl7E2t5xmqjxA9atdlx4svcE7/F9PGl9lon4Wi+YRZAqkum4j2CfvlB7grpGCj5YSBvcGL9oG+1WKfSRsEiBirIg3GJgbU+Ba/adbHOi4d3c89CxHV/m/kbOA/zx49CiEn+y/kRVndMQMmzW9/1bky8953shi5+HE4Bb+HG7qI7G214hpGPNyYVPjkH6XbH36nq1mWuutmmhwMzTIkdO3gy24/S46q7wXxqt4Pt4koY1sQpbKVgUcvPWwcpGYBkiWWGh6dQ3IoMf+BO3IwLKhkNY2e5ko0Zyl+QRe1//vAhadBcxv5lZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f7794d98-319b-444d-313c-08df56456788
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:40:20.2479 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1aa2LY9E5411d1L8Nx6k3WiPTExcd8HFapx3QCmrR03ALNFm9Vj0e2GfgyvVuCQyTxn/UvLMevyujMm042crSw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The workarounds query takes the ids from the workaround names. Fail on
names that are not ids and are not in a short list of known exceptions,
so a workaround doesn't go missing from the query by mistake.

Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c | 53 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_wa.c                    |  6 ++-
 drivers/gpu/drm/xe/xe_wa.h                    |  2 +
 3 files changed, 59 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c b/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c
index 7e2fc39ac62c..46ec4595159b 100644
--- a/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c
+++ b/drivers/gpu/drm/xe/tests/xe_rtp_tables_test.c
@@ -94,6 +94,53 @@ static void xe_rtp_table_missing_upper_bound_test(struct kunit *test)
 
 RTP_TABLE_PARAM(register_whitelist);
 
+static const char * const names_without_id[] = {
+	"FtrPerCtxtPreemptionGranularityControl",
+	"WaDisableGPGPUMidThreadPreemption",
+	"WaAllowPMDepthAndInvocationCountAccessFromUMD",
+	"allow_read_ctx_timestamp",
+	"allow_read_queue_timestamp",
+	"15015404425_disable",
+	"22019338487_display",
+};
+
+static void check_wa_name(struct kunit *test, const char *name)
+{
+	char *s, *tok;
+	u64 id;
+
+	if (!name)
+		return;
+
+	s = kunit_kstrdup(test, name, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, s);
+
+	while ((tok = strsep(&s, ","))) {
+		tok = strim(tok);
+		KUNIT_EXPECT_TRUE_MSG(test, !kstrtou64(tok, 10, &id) ||
+				      match_string(names_without_id,
+						   ARRAY_SIZE(names_without_id), tok) >= 0,
+				      "\"%s\" is not a workaround id", tok);
+	}
+}
+
+static void xe_rtp_table_wa_name_test(struct kunit *test)
+{
+	const struct xe_rtp_entry_sr *entry = test->param_value;
+
+	check_wa_name(test, entry->name);
+}
+
+static void xe_rtp_table_oob_wa_name_test(struct kunit *test)
+{
+	const struct xe_rtp_entry *entry = test->param_value;
+
+	check_wa_name(test, entry->name);
+}
+
+RTP_TABLE_PARAM(engine_was);
+RTP_TABLE_PARAM(lrc_was);
+
 static struct kunit_case xe_rtp_table_tests[] = {
 	KUNIT_CASE_PARAM(xe_rtp_table_gt_test, gt_was_gen_params),
 	KUNIT_CASE_PARAM(xe_rtp_table_gt_test, gt_tunings_gen_params),
@@ -101,6 +148,12 @@ static struct kunit_case xe_rtp_table_tests[] = {
 	KUNIT_CASE_PARAM(xe_rtp_table_dev_oob_test, device_oob_was_gen_params),
 	KUNIT_CASE_PARAM(xe_rtp_table_missing_upper_bound_test,
 			 register_whitelist_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_wa_name_test, gt_was_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_wa_name_test, engine_was_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_wa_name_test, lrc_was_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_wa_name_test, register_whitelist_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_oob_wa_name_test, oob_was_gen_params),
+	KUNIT_CASE_PARAM(xe_rtp_table_oob_wa_name_test, device_oob_was_gen_params),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_wa.c b/drivers/gpu/drm/xe/xe_wa.c
index cf55ce8fc52b..d931fb1cbd06 100644
--- a/drivers/gpu/drm/xe/xe_wa.c
+++ b/drivers/gpu/drm/xe/xe_wa.c
@@ -313,7 +313,7 @@ VISIBLE_IF_KUNIT const struct xe_rtp_table_sr gt_was = XE_RTP_TABLE_SR(
 );
 EXPORT_SYMBOL_IF_KUNIT(gt_was);
 
-static const struct xe_rtp_table_sr engine_was = XE_RTP_TABLE_SR(
+VISIBLE_IF_KUNIT const struct xe_rtp_table_sr engine_was = XE_RTP_TABLE_SR(
 	/* Workarounds applying over a range of IPs */
 
 	{ XE_RTP_NAME("22010931296, 18011464164, 14010919138"),
@@ -623,8 +623,9 @@ static const struct xe_rtp_table_sr engine_was = XE_RTP_TABLE_SR(
 	  XE_RTP_ACTIONS(SET(TDL_CHICKEN, BIT_APQ_OPT_DIS))
 	},
 );
+EXPORT_SYMBOL_IF_KUNIT(engine_was);
 
-static const struct xe_rtp_table_sr lrc_was = XE_RTP_TABLE_SR(
+VISIBLE_IF_KUNIT const struct xe_rtp_table_sr lrc_was = XE_RTP_TABLE_SR(
 	{ XE_RTP_NAME("16011163337"),
 	  XE_RTP_RULES(GRAPHICS_VERSION_RANGE(1200, 1210), ENGINE_CLASS(RENDER)),
 	  /* read verification is ignored due to 1608008084. */
@@ -803,6 +804,7 @@ static const struct xe_rtp_table_sr lrc_was = XE_RTP_TABLE_SR(
 	  XE_RTP_ACTIONS(SET(CHICKEN_RASTER_1, DIS_CLIP_NEGATIVE_BOUNDING_BOX))
 	},
 );
+EXPORT_SYMBOL_IF_KUNIT(lrc_was);
 
 static const struct xe_rtp_entry oob_was_entries[] = {
 #include <generated/xe_wa_oob.c>
diff --git a/drivers/gpu/drm/xe/xe_wa.h b/drivers/gpu/drm/xe/xe_wa.h
index 1ab96c69cf72..58d0345e18c7 100644
--- a/drivers/gpu/drm/xe/xe_wa.h
+++ b/drivers/gpu/drm/xe/xe_wa.h
@@ -28,6 +28,8 @@ int xe_wa_init_ids(struct xe_device *xe);
 
 #if IS_ENABLED(CONFIG_DRM_XE_KUNIT_TEST)
 extern const struct xe_rtp_table_sr gt_was;
+extern const struct xe_rtp_table_sr engine_was;
+extern const struct xe_rtp_table_sr lrc_was;
 extern __maybe_unused const struct xe_rtp_table oob_was;
 extern __maybe_unused const struct xe_rtp_table device_oob_was;
 #endif
-- 
2.56.0

