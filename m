Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0223606A333
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=acIdD9TK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A51BD10F005;
	Wed,  2 Dec 2026 05:27:53 +0000 (UTC)
Received: from BL2PR02CU003.outbound.protection.outlook.com
 (mail-eastusazon11011035.outbound.protection.outlook.com [52.101.52.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC9410E93D;
 Wed,  2 Dec 2026 05:27:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H3TMuRbjbEpHtTR49APOk+0yeTuyNF6ApMShSss3UitmTc587Wb1hGuWMtuEjQxtdMbAnsXkxdYMCiJ4Eja2R4m4D9XxUqxymffblMxTEm21MZf8hRRdwBcdAfiKr0bLMHQN07VyTvc6HCz2OhFph6BbPOWHdbkiSGbpYN7H4zwIO7UG2yHtCDDkJswbxQ2C5lyHQJq7KoLtDKcvPFr7DGYeVRFr6TAOGDvif3VC4bczAGm1RaZg8ILj3fY/o8ElmhJvr9+cgP5kTVGa9hJVPpyuWzq/Au/W6G1013fKeQeX4+9Ya+wK21ibX0rvvlk6/3pmObH/G7v5sZivaW9IlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SwzeyZEJKyqDivqnLWCls2m2OWdQd8YI9k+fnVZFK9I=;
 b=bUfrcmAj/4ky/bXaxpObyl5iHazJPx84dQVsh3h/CN0MM11jApF5a4bzm0o1HzqAj+zfoR1p0UPuooL4YUXNszNlBOCCyjgcxWh7erhiQbEqnlfikZ+eb7Pui47dSNkDvpb7aFuyoNUnQ+LuTpmRkfowBT4JKaAh4AJEHsT+X7oJL7Xoc9K/U2LXrMGLIzy0TCu8RnDvyrdOhbwEvNITy0mL1PH30lq4gmQJkIQxRtEs/tSWmj8n6A5ZIwvyRgDC3XMUe28aow5D/Edy0ldh2+EoAfAhlfUV05XLFzlYBK5U4gVNmjo556T9Qsr1mCoI7hUkiZ5aU/vY0D/53+7jHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SwzeyZEJKyqDivqnLWCls2m2OWdQd8YI9k+fnVZFK9I=;
 b=acIdD9TKyTODFThpCzWCC7HBAjGki/K5FRVQbDtDXK3CkvGzI6kHWh7sP50cb/5hKZ+qLdyoLFd2+i1m5mgUBH2pB/cNoUqkUKz0wCJxgsuC+nQu0ucr1vJ8sLMvn75tM/AQ+DFa2p84MjRqJekdnB2KPj/wQdfRDXPDf9ug0EYSZx+riA59i52l1tw60QxIQQBeTu4okAJ0EihvRDoYdAODzb0gC4R7AuIiSDAqAKt4v/MKgT2DPfSB5uFISUpViqZthiWz3tyoPiLH+/xncKBanmVCTfGk4QlzhRcTEoQO930xwnFE9/tpfAYyuObT3GHjbyLfLL4qLXjnTO5rsA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM4PR12MB5819.namprd12.prod.outlook.com (2603:10b6:8:63::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:27:38 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:27:38 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:33 +0900
Subject: [PATCH 15/19] drm/nouveau: Add ACR loader and PMU firmware boot on
 GV11B
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-15-758af3553ef6@nvidia.com>
References: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
In-Reply-To: <20261202-nouveau-gv11b-v1-0-758af3553ef6@nvidia.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-tegra@vger.kernel.org, Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TY6P286CA0005.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b8::13) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM4PR12MB5819:EE_
X-MS-Office365-Filtering-Correlation-Id: 759fe417-92ce-4bf6-8a95-08df5034fa49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|7416014|23010399003|10070799003|22082099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022115727099003|261102123227099003|261028144727099003|261009223027099003|11063799006|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: qYIo0RrJ0d0xaQWQgD1f8xlrNo0hjQ9946+YimpFN5iL+aIFjnVA/fFr0n6nz6qKQCkQSuxRKLx+YfjYXE7jgoeh+cT2GfWP2Men9p6hsGp3PqG43uIVjxGeCg/Oc8oZSnJTo6N9OmT+gdHkxhSpeVLhtarG2moca5OzD2TqI9YS/++PaTKEmegUQ918+zLQZ3/BPT7d5zBZUOGJw6itxvXkmubypYmP9Lc75+WU3WDwvyO7sk1OmvjRcrTNm3MWt5rDacHERi6wkK5YOE55nXgG0Xf76zzvOk8A1y6i8mqCKCDHvRiJyh/qFhiYnSMcaf/8fCb8BVcJMkCFnvC2GlsSWOZM0q59b7ZZGyDfeDXHWdxuUftU5f2KAKBHfl2ystppSPFsFjKx4xa1H9XR+upjhJ3P6xWc8I4Wr9zOjK7WVI8ovXHXD6zydXzXDYt5q1xdtU+ek3BSOpHVG3VJcDLLYV+fOU6Zho19XLV3zk/wJQ13AdC7ykIzetlASlrD4Yb2+rT6Exk9FzHM33nTm2Mb2hbTxZNETvjtmWqGBAopenDap+YRszVYhaGLJDFAjQReUqcrCObMggz3nh8ZGoq1PyGkfnC2bsmuVYa9g0pPkKMsXPJfBG2g9bY6Ia1YxJpyfVJfrfR47YfLbQmvTik23c57BD+WF1BJIT8MJWk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(10070799003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022115727099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QVV1YXlWbGhFYUdaYWtJdlRqT0t0QTU2YjR0M0Fmd0l5SnN3Ym93TG5qeDJ2?=
 =?utf-8?B?UmZCbkloeWlJSXZCSjEwTTY5eTRWV04vSmpVL2lnQjRFaFJ2TWFXRzRIZUZl?=
 =?utf-8?B?bXlmMEZvVkx4VXBRbDk3ajdlT1VpZUEycHViVXdnblMxM3RIYnFpRzB6Q0sy?=
 =?utf-8?B?WjRsdlFYU053SVRaZjMzR2c3R2ZuMm1KaVFNVWMwemxDZVVkbWs0cW1iMUtX?=
 =?utf-8?B?UDFiSW9DNEVGbXB5N0xVY3dpUUlLMGNXZU4vR1hMZnhVQjVnUDh3MWFQL2dv?=
 =?utf-8?B?WE9uMVpkcHNwRFBpMm9IMHZhSk0xM3h4RjM5MUUxT3gvNGRkclZ1T1NmZzZ6?=
 =?utf-8?B?K281dSt6N1QxdGVsSERUYWx0eDQxNXptaEFkNDVnYUQzS2thUXV2Tkswc2s5?=
 =?utf-8?B?anFnMThlcENtaFdIbWVqMUVFdXJ0VHBRQUk1Z3owdG9HZXRYV1ZXRUd3TE9N?=
 =?utf-8?B?Z1NnMjRQZ0NNRkNBdy9maGRVSTR3cW85amhOL092S3NobjdhTi9pTXlTVHdy?=
 =?utf-8?B?U1lyOEhaVUMrdGM1bWdxd0I4RW55YUNVQmVMSVEvYXY2Y1ptTzJENUNYZm9a?=
 =?utf-8?B?L3o1OUMyR2J0cjFiMXg5VFpBYmFreTMyc0hBNlVkdHRuOWhya0kxRC8yS1lX?=
 =?utf-8?B?MkE2TWV5aks2azNWL2IvaEhYT293ZlhUVkVpUmlMYlJ5ZFFKT2NNVVJQZTVi?=
 =?utf-8?B?RkEzUDVqRnRUSnQrbWdSenVDVy9wS2NxdEZvNHNDTHVMaHVBR09WTExQbGJX?=
 =?utf-8?B?aVFweEhOdHNWdmJrd01uV1VhMnM2bXBJNGw4S2doaTRjYXg4OEtKWDVaeDJJ?=
 =?utf-8?B?Qk12TVI2WWxFczdXWGs4WW13dWE3RHBMZFVOMEc5UW1XNVNoZU9ZK1JDTTZP?=
 =?utf-8?B?a2hYakdUQ1N3a3BpUnZZNTA3akJ5Sy9Ia3k4OW1HSmozcUFYSjc4UE1DY0ZD?=
 =?utf-8?B?d1FBbmJvZUNJZEwwbXNtTEcxK3UvUVRKY1JQckNGWnhXVXlUZ0JCNitkdkl4?=
 =?utf-8?B?MXNvT1lEMzNpNHJRd0diTnpUc1NVOHZ6NDNQYTRpTUhZUzl2MUtYRm1VWHRN?=
 =?utf-8?B?cGdjY1lrL0FUbmlUSE40T1RNeXN0bUNKb3J5NTdKQW5zY0ladjN5VWd3L3N5?=
 =?utf-8?B?U25nT2dBUGIwWVhLOUVFSmJEQzlmQ3J0Y0dYOSs4RTMrOEQ2VFkxZjlVUHBV?=
 =?utf-8?B?Qk5UZ01vMDA3ZCtIUnhubC83d3o0Y2VVY2Z1bXVtL05EYnJ5NWtjOUpCTTg5?=
 =?utf-8?B?NTZVbFZmT2UxZnc5cVlCVGZSa3Z6ZDFYeCt1STBwOGhDSEJTWllTQVh4NDNK?=
 =?utf-8?B?OUVMbGxkT253a1RsMmxpVjN6Yi9ic1RZbTI5VWJVeGZ1OGhaaXNaeUF5ZytC?=
 =?utf-8?B?VlpHbHNCc1g0dDZGSU56L1ErTndpRUJTSWM1TU80dVEvdW5taDBlRDBpTmJE?=
 =?utf-8?B?L2tkZE12VEVRMjBSaHYzR2ZtQ1R6ckhnNFFqQzJwaHNYemJhV0tIRHpNRHQ5?=
 =?utf-8?B?QktodC9vRmgyT1hGM3BTU2lkVDVEckE0Yk5zNkpqaHh5WndsQ0dOTkxNTGVa?=
 =?utf-8?B?TmpMZVhBYlJmOTVRRWRDR3NsTzJZcWsrVDhiL1JXcGJzR0NkUUpMOXFwWFJn?=
 =?utf-8?B?dHlhOG5PUHgvSjVuSWlQckM5K3E0QWd4MDYybFV4bmwzekFNS2Y4V1p5NXVp?=
 =?utf-8?B?UitaVHRZOGNQRCs4VHVra2s3citxUVNSYmFWZkFDMWVHSEh6OEU4eUxNWVdm?=
 =?utf-8?B?dEFwb2Y0MTVQSmtpYjVJSjlGRnNNRlZqTVlwcUg5SVhKU0pIYndhZHNWdi9O?=
 =?utf-8?B?TTlXV1REZWF2NjVXMCtYV254TzA2UTdySkV2a2xKOG5WbTNhZEsrZWVpRThD?=
 =?utf-8?B?NzJoR21Ga1lEd1psTVR5dUdFbWE5NVBOQmx6U2V4TkdKYU1HT3FNVm4wK0tB?=
 =?utf-8?B?anpqS1REdXJVaHhJS1FGbHl6KzZOWkQwSkR2ZHJwV0w2YWN2Z0JnV1RJSGdP?=
 =?utf-8?B?UHRKK215dWZaTFBSM2w3UlJ6dmo2NE03YVNTTEpYaTRUQ1YzU2JSdUczS0hn?=
 =?utf-8?B?Q1BqN2h4WXVpaXVFNGdTYWNFVFVUVVl4ZUU4dmV1UlYxMWVPckp2L1Z0eWVO?=
 =?utf-8?B?cG9Md2FYN2FMa0JoYTEwenNyQVZsSWpuek1HbEJ2YlhrUjVua2R0TGpic0h3?=
 =?utf-8?B?VHZmYjRIVENGaldYaHcwR0E1b2NzQkdpd3dYMGMyY1Jka25kK3NFQmVQRlM5?=
 =?utf-8?B?OUNzVE9CQ0JPYkZOVU5OQ3JQdnpiK2JPcklVeDNRT0xXRDFnQnNNTDNsdzBZ?=
 =?utf-8?B?eGFGNWpZaEJBa0EwbzE5NzBaYTRjYXByallOeGkxazQyQzQ3cE8xQ21yU1B6?=
 =?utf-8?Q?3/WhAqCzVaT4hcTgd7LFetREtLJWKAyFYyMA3/EzVpvlq?=
X-MS-Exchange-AntiSpam-MessageData-1: ahh8wfgOK6E2pw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 759fe417-92ce-4bf6-8a95-08df5034fa49
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:27:37.9167 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /szHqBhfg1c2sz9cn/LwQIa67pEvrQzma0/irJjF3XItCNB0UU3cBR+uuTZ6bOBmUnP6H7N4nWSw2qFJmuM9Ag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB5819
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

Add support for ACR and PMU firmware boot on GV11B. Like GP10B, both the
ACR loader and PMU firmware run on the PMU. GV11B reuses the GP102 WPR
image layout with the PMU as bootstrap owner. The PMU firmware uses new
boot arguments and a new initialization message.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h |   1 +
 drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h |   1 +
 drivers/gpu/drm/nouveau/nvkm/engine/device/base.c |   2 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c   |  11 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c   |  71 +++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild    |   1 +
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c   |   6 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c   |   3 +-
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c   | 185 ++++++++++++++++++++++
 drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h    |   5 +
 12 files changed, 282 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
index 73d2a6ae9ab2..9f6b7387cd49 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/acr.h
@@ -66,6 +66,7 @@ int gp102_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gp108_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
 int gp10b_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
 int gv100_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
+int gv11b_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
 int tu102_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
 int ga102_acr_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_acr **);
 
diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h
index f57a3a5a288d..74f9037650ab 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/pmu.h
@@ -52,6 +52,7 @@ int gm200_pmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gm20b_pmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_pmu **);
 int gp102_pmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_pmu **);
 int gp10b_pmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_pmu **);
+int gv11b_pmu_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_pmu **);
 
 /* interface to MEMX process running on PMU */
 struct nvkm_memx;
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index c6ea6d415fe9..6b017eadad67 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2337,6 +2337,7 @@ nv140_chipset = {
 static const struct nvkm_device_chip
 nv15b_chipset = {
 	.name = "GV11B",
+	.acr      = { 0x00000001, gv11b_acr_new },
 	.bar      = { 0x00000001, gv11b_bar_new },
 	.bus      = { 0x00000001, gf100_bus_new },
 	.fault    = { 0x00000001, gv100_fault_new },
@@ -2346,6 +2347,7 @@ nv15b_chipset = {
 	.ltc      = { 0x00000001, gp102_ltc_new },
 	.mc       = { 0x00000001, gp10b_mc_new },
 	.mmu      = { 0x00000001, gv11b_mmu_new },
+	.pmu      = { 0x00000001, gv11b_pmu_new },
 	.privring = { 0x00000001, gp10b_privring_new },
 	.timer    = { 0x00000001, gk20a_timer_new },
 	.top      = { 0x00000001, gk104_top_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild
index 5731f35b11e1..ad80d89e1f7d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/Kbuild
@@ -6,6 +6,7 @@ nvkm-y += nvkm/subdev/acr/gm20b.o
 nvkm-y += nvkm/subdev/acr/gp102.o
 nvkm-y += nvkm/subdev/acr/gp108.o
 nvkm-y += nvkm/subdev/acr/gv100.o
+nvkm-y += nvkm/subdev/acr/gv11b.o
 nvkm-y += nvkm/subdev/acr/gp10b.o
 nvkm-y += nvkm/subdev/acr/tu102.o
 nvkm-y += nvkm/subdev/acr/ga100.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
index 084f28449e52..db76979406bc 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gp102.c
@@ -74,7 +74,8 @@ gp102_acr_wpr_build_lsb(struct nvkm_acr *acr, struct nvkm_acr_lsfw *lsfw)
 }
 
 int
-gp102_acr_wpr_build(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos)
+gp102_acr_wpr_build_(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos,
+		     enum nvkm_acr_lsf_id bootstrap_owner)
 {
 	struct nvkm_acr_lsfw *lsfw;
 	u32 offset = 0;
@@ -86,7 +87,7 @@ gp102_acr_wpr_build(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos)
 		struct wpr_header_v1 hdr = {
 			.falcon_id = lsfw->id,
 			.lsb_offset = lsfw->offset.lsb,
-			.bootstrap_owner = NVKM_ACR_LSF_SEC2,
+			.bootstrap_owner = bootstrap_owner,
 			.lazy_bootstrap = rtos && lsfw->id != rtos->id,
 			.bin_version = sig->version,
 			.status = WPR_HEADER_V1_STATUS_COPY,
@@ -115,6 +116,12 @@ gp102_acr_wpr_build(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos)
 	return 0;
 }
 
+int
+gp102_acr_wpr_build(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos)
+{
+	return gp102_acr_wpr_build_(acr, rtos, NVKM_ACR_LSF_SEC2);
+}
+
 int
 gp102_acr_wpr_alloc(struct nvkm_acr *acr, u32 wpr_size)
 {
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c
new file mode 100644
index 000000000000..82f5c293dbe6
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/gv11b.c
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: MIT
+#include "priv.h"
+
+#include <core/memory.h>
+#include <nvfw/acr.h>
+
+static int
+gv11b_acr_load_setup(struct nvkm_falcon_fw *fw)
+{
+	struct flcn_acr_desc_v1 *desc = (void *)&fw->fw.img[fw->dmem_base_img];
+	struct nvkm_acr *acr = fw->falcon->owner->device->acr;
+
+	desc->ucode_blob_base = nvkm_memory_addr(acr->wpr);
+	desc->ucode_blob_size = nvkm_memory_size(acr->wpr);
+	desc->regions.no_regions = 1;
+	desc->wpr_offset = 0;
+	flcn_acr_desc_v1_dump(&acr->subdev, desc);
+	return 0;
+}
+
+static const struct nvkm_falcon_fw_func
+gv11b_acr_load_0 = {
+	.signature = gm200_flcn_fw_signature,
+	.reset = gm200_flcn_fw_reset,
+	.setup = gv11b_acr_load_setup,
+	.load = gm200_flcn_fw_load,
+	.load_bld = gp108_acr_hsfw_load_bld,
+	.boot = gm200_flcn_fw_boot,
+};
+
+static int
+gv11b_acr_wpr_build(struct nvkm_acr *acr, struct nvkm_acr_lsf *rtos)
+{
+	return gp102_acr_wpr_build_(acr, rtos, NVKM_ACR_LSF_PMU);
+}
+
+#if IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC)
+MODULE_FIRMWARE("nvidia/gv11b/acr/bl.bin");
+MODULE_FIRMWARE("nvidia/gv11b/acr/ucode_load.bin");
+#endif
+
+static const struct nvkm_acr_hsf_fwif
+gv11b_acr_load_fwif[] = {
+	{ 0, gm200_acr_hsfw_ctor, &gv11b_acr_load_0, NVKM_ACR_HSF_PMU, 0, 0x10 },
+	{}
+};
+
+static const struct nvkm_acr_func
+gv11b_acr = {
+	.load = gv11b_acr_load_fwif,
+	.wpr_parse = gp102_acr_wpr_parse,
+	.wpr_layout = gp102_acr_wpr_layout,
+	.wpr_alloc = gm20b_acr_wpr_alloc,
+	.wpr_build = gv11b_acr_wpr_build,
+	.wpr_patch = gp102_acr_wpr_patch,
+	.wpr_check = gm200_acr_wpr_check,
+	.init = gm200_acr_init,
+};
+
+static const struct nvkm_acr_fwif
+gv11b_acr_fwif[] = {
+	{ 0, gm20b_acr_load, &gv11b_acr },
+	{}
+};
+
+int
+gv11b_acr_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_acr **pacr)
+{
+	return nvkm_acr_new_(gv11b_acr_fwif, device, type, inst, pacr);
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h
index 4881c8ba3880..a401148bcace 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/acr/priv.h
@@ -47,6 +47,7 @@ int gp102_acr_wpr_parse(struct nvkm_acr *);
 u32 gp102_acr_wpr_layout(struct nvkm_acr *);
 int gp102_acr_wpr_alloc(struct nvkm_acr *, u32 wpr_size);
 int gp102_acr_wpr_build(struct nvkm_acr *, struct nvkm_acr_lsf *);
+int gp102_acr_wpr_build_(struct nvkm_acr *, struct nvkm_acr_lsf *, enum nvkm_acr_lsf_id);
 int gp102_acr_wpr_build_lsb(struct nvkm_acr *, struct nvkm_acr_lsfw *);
 int gp102_acr_wpr_patch(struct nvkm_acr *, s64);
 
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild
index eafc9321a08a..3562d9882b0e 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/Kbuild
@@ -13,3 +13,4 @@ nvkm-y += nvkm/subdev/pmu/gm200.o
 nvkm-y += nvkm/subdev/pmu/gm20b.o
 nvkm-y += nvkm/subdev/pmu/gp102.o
 nvkm-y += nvkm/subdev/pmu/gp10b.o
+nvkm-y += nvkm/subdev/pmu/gv11b.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c
index 2ed04da3621d..c23fb0a7676d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gm20b.c
@@ -140,7 +140,7 @@ gm20b_pmu_acr_init_wpr_callback(void *priv, struct nvfw_falcon_msg *hdr)
 	return 0;
 }
 
-static int
+int
 gm20b_pmu_acr_init_wpr(struct nvkm_pmu *pmu)
 {
 	struct nv_pmu_acr_init_wpr_region_cmd cmd = {
@@ -181,7 +181,7 @@ gm20b_pmu_initmsg(struct nvkm_pmu *pmu)
 	return gm20b_pmu_acr_init_wpr(pmu);
 }
 
-static void
+void
 gm20b_pmu_recv(struct nvkm_pmu *pmu)
 {
 	if (!pmu->initmsg_received) {
@@ -197,7 +197,7 @@ gm20b_pmu_recv(struct nvkm_pmu *pmu)
 	nvkm_falcon_msgq_recv(pmu->msgq);
 }
 
-static void
+void
 gm20b_pmu_fini(struct nvkm_pmu *pmu)
 {
 	/*TODO: shutdown RTOS. */
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c
index d393bc540f86..1dcdca217079 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gp10b.c
@@ -34,7 +34,8 @@ gp10b_pmu_acr_bootstrap_multiple_falcons_cb(void *priv,
 		container_of(hdr, typeof(*msg), msg.hdr);
 	return msg->falcon_mask;
 }
-static int
+
+int
 gp10b_pmu_acr_bootstrap_multiple_falcons(struct nvkm_falcon *falcon, u32 mask)
 {
 	struct nvkm_pmu *pmu = container_of(falcon, typeof(*pmu), falcon);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c
new file mode 100644
index 000000000000..49a99c96da71
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/gv11b.c
@@ -0,0 +1,185 @@
+// SPDX-License-Identifier: MIT
+#include "priv.h"
+
+#include <core/memory.h>
+#include <core/tegra.h>
+#include <subdev/acr.h>
+#include <nvfw/flcn.h>
+#include <nvfw/pmu.h>
+
+struct gv11b_pmu_args {
+	u32 freq_hz;
+	u32 trace[3];
+	u8 secure_mode;
+	u8 raise_priv_sec;
+	u8 pad[2];
+	u32 gc6_ctx[3];
+	u32 gc6_bsod_ctx[3];
+	u32 super_surface[3];
+	u32 flags;
+};
+
+static void
+gv11b_pmu_acr_bld_write(struct nvkm_acr *acr, u32 bld, struct nvkm_acr_lsfw *lsfw)
+{
+	const u64 base = lsfw->offset.img + lsfw->app_start_offset;
+	const struct flcn_bl_dmem_desc_v2 desc = {
+		.ctx_dma = FALCON_DMAIDX_UCODE,
+		.code_dma_base = base,
+		.non_sec_code_off = lsfw->app_resident_code_offset,
+		.non_sec_code_size = lsfw->app_resident_code_size,
+		.code_entry_point = lsfw->app_imem_entry,
+		.data_dma_base = base + lsfw->app_resident_data_offset,
+		.data_size = lsfw->app_resident_data_size,
+		.argc = 1,
+		.argv = lsfw->falcon->data.limit - sizeof(struct gv11b_pmu_args),
+	};
+
+	nvkm_wobj(acr->wpr, bld, &desc, sizeof(desc));
+}
+
+static void
+gv11b_pmu_acr_bld_patch(struct nvkm_acr *acr, u32 bld, s64 adjust)
+{
+	struct flcn_bl_dmem_desc_v2 desc;
+
+	nvkm_robj(acr->wpr, bld, &desc, sizeof(desc));
+	desc.code_dma_base += adjust;
+	desc.data_dma_base += adjust;
+	nvkm_wobj(acr->wpr, bld, &desc, sizeof(desc));
+}
+
+static const struct nvkm_acr_lsf_func
+gv11b_pmu_acr = {
+	.flags = NVKM_ACR_LSF_DMACTL_REQ_CTX,
+	.bld_size = sizeof(struct flcn_bl_dmem_desc_v2),
+	.bld_write = gv11b_pmu_acr_bld_write,
+	.bld_patch = gv11b_pmu_acr_bld_patch,
+	.bootstrap_falcons = BIT_ULL(NVKM_ACR_LSF_PMU) |
+			     BIT_ULL(NVKM_ACR_LSF_FECS) |
+			     BIT_ULL(NVKM_ACR_LSF_GPCCS),
+	.bootstrap_falcon = gm20b_pmu_acr_bootstrap_falcon,
+	.bootstrap_multiple_falcons = gp10b_pmu_acr_bootstrap_multiple_falcons,
+};
+
+static int
+gv11b_pmu_initmsg(struct nvkm_pmu *pmu)
+{
+	struct {
+		struct nvfw_falcon_msg hdr;
+		u8 msg_type;
+		u8 queue_index[5];
+		u16 queue_size[5];
+		u16 queue_offset;
+		u16 sw_managed_area_offset;
+		u16 sw_managed_area_size;
+		u16 os_debug_entry_point;
+		u8 dummy[18];
+		u8 pad[2];
+	} __aligned(4) msg;
+	u32 offset;
+	int ret;
+
+	ret = nvkm_falcon_msgq_recv_initmsg(pmu->msgq, &msg, sizeof(msg));
+	if (ret)
+		return ret;
+
+	if (msg.hdr.unit_id != NV_PMU_UNIT_INIT ||
+	    msg.msg_type != NV_PMU_INIT_MSG_INIT)
+		return -EINVAL;
+
+	offset = msg.queue_offset;
+	nvkm_falcon_cmdq_init(pmu->hpq, msg.queue_index[0], offset, msg.queue_size[0]);
+	offset += msg.queue_size[0];
+	nvkm_falcon_cmdq_init(pmu->lpq, msg.queue_index[1], offset, msg.queue_size[1]);
+	offset += msg.queue_size[1];
+	nvkm_falcon_msgq_init(pmu->msgq, msg.queue_index[2], offset, msg.queue_size[2]);
+	return gm20b_pmu_acr_init_wpr(pmu);
+}
+
+static int
+gv11b_pmu_init(struct nvkm_pmu *pmu)
+{
+	struct nvkm_device *device = pmu->subdev.device;
+	struct nvkm_device_tegra *tegra = device->func->tegra(device);
+	struct nvkm_falcon *falcon = &pmu->falcon;
+	struct gv11b_pmu_args args = {
+		.freq_hz = clk_get_rate(tegra->clk_pwr),
+		.secure_mode = true,
+	};
+	int ret;
+
+	ret = nvkm_falcon_get(falcon, &pmu->subdev);
+	if (ret)
+		return ret;
+
+	pmu->initmsg_received = false;
+	ret = nvkm_falcon_pio_wr(falcon, (u8 *)&args, 0, 0, DMEM,
+				 falcon->data.limit - sizeof(args), sizeof(args), 0, false);
+	if (ret) {
+		nvkm_falcon_put(falcon, &pmu->subdev);
+		return ret;
+	}
+	nvkm_falcon_start(falcon);
+	return 0;
+}
+
+static void
+gv11b_pmu_flcn_bind_inst(struct nvkm_falcon *falcon, int target, u64 addr)
+{
+	u32 phys = 4; /* VRAM */
+
+	if (target == 2)
+		phys = 5; /* Coherent system memory */
+	else if (target == 3)
+		phys = 6; /* Noncoherent system memory */
+
+	gm200_pmu_flcn_bind_inst(falcon, target, addr);
+	nvkm_falcon_wr32(falcon, 0xe00, phys); /* DMAIDX_UCODE */
+	nvkm_falcon_wr32(falcon, 0xe08, phys); /* DMAIDX_PHYS_VID */
+}
+
+static const struct nvkm_falcon_func
+gv11b_pmu_flcn = {
+	.disable = gm200_flcn_disable,
+	.enable = gm200_flcn_enable,
+	.reset_eng = gp102_flcn_reset_eng,
+	.reset_wait_mem_scrubbing = gm200_flcn_reset_wait_mem_scrubbing,
+	.debug = 0xc08,
+	.bind_inst = gv11b_pmu_flcn_bind_inst,
+	.bind_stat = gm200_flcn_bind_stat,
+	.imem_pio = &gm200_flcn_imem_pio,
+	.dmem_pio = &gm200_flcn_dmem_pio,
+	.start = nvkm_falcon_v1_start,
+	.cmdq = { 0x800, 0x820, 4 },
+	.msgq = { 0x4c8, 0x4cc, 0 },
+};
+
+static const struct nvkm_pmu_func
+gv11b_pmu = {
+	.flcn = &gv11b_pmu_flcn,
+	.init = gv11b_pmu_init,
+	.fini = gm20b_pmu_fini,
+	.intr = gt215_pmu_intr,
+	.recv = gm20b_pmu_recv,
+	.initmsg = gv11b_pmu_initmsg,
+};
+
+#if IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC)
+MODULE_FIRMWARE("nvidia/gv11b/pmu/desc.bin");
+MODULE_FIRMWARE("nvidia/gv11b/pmu/image.bin");
+MODULE_FIRMWARE("nvidia/gv11b/pmu/sig.bin");
+#endif
+
+static const struct nvkm_pmu_fwif
+gv11b_pmu_fwif[] = {
+	{ 0, gm20b_pmu_load, &gv11b_pmu, &gv11b_pmu_acr },
+	{}
+};
+
+int
+gv11b_pmu_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_pmu **ppmu)
+{
+	return nvkm_pmu_new_(gv11b_pmu_fwif, device, type, inst, ppmu);
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h
index 2d0a8fa6f196..f885ac34277a 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/pmu/priv.h
@@ -49,10 +49,15 @@ extern const struct nvkm_falcon_func gm200_pmu_flcn;
 void gm200_pmu_flcn_bind_inst(struct nvkm_falcon *, int, u64);
 
 extern const struct nvkm_pmu_func gm20b_pmu;
+int gm20b_pmu_acr_init_wpr(struct nvkm_pmu *);
+void gm20b_pmu_recv(struct nvkm_pmu *);
+void gm20b_pmu_fini(struct nvkm_pmu *);
 void gm20b_pmu_acr_bld_patch(struct nvkm_acr *, u32, s64);
 void gm20b_pmu_acr_bld_write(struct nvkm_acr *, u32, struct nvkm_acr_lsfw *);
 int gm20b_pmu_acr_bootstrap_falcon(struct nvkm_falcon *, enum nvkm_acr_lsf_id);
 
+int gp10b_pmu_acr_bootstrap_multiple_falcons(struct nvkm_falcon *, u32);
+
 struct nvkm_pmu_fwif {
 	int version;
 	int (*load)(struct nvkm_pmu *, int ver, const struct nvkm_pmu_fwif *);

-- 
2.56.1

