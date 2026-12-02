Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74895606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 05:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZDFnbOOp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CD238911A;
	Wed,  2 Dec 2026 05:27:04 +0000 (UTC)
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazon11012023.outbound.protection.outlook.com [52.101.43.23])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 187928911A;
 Wed,  2 Dec 2026 05:26:58 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NPrQI0mTKzk2T9M6rLZZoLehbkqwY9T8L3dt+ayz9bTK5SDxhh1aI7HQCM5OIOeJsTKDH3V1l9QXYKUB7dDxM9ngN15cfOMHYphBfSCbVQHV7jnZFSZemxXYGi16weVim2S2vpaKaYPR91llEMEmlX41tmqQC7k0eneIS/aVeLyqUlshMuiKUn5HyIlSwoXmaOq879iiB6b48zDDQW9nvw0ZFLP+ETYFrmfgJEGzkyQdt09kjvyeSFi9bGrdvn8SEK1aIqX6b3sEvK39Nbfnw2RgjBvgr9VHv8JYuusovCU+2drV9z2Dyf7ZXEd0aWcHwBNaeCLnTEL6lBaocvs4wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LxXgYl4wk1WBMV8soVWUC1F86zPnzSbRc43mEe8t0Ss=;
 b=e6GFu3LoCs90wi90QMkSvlU4pBu/owiA6i4YVJVmebQEyJoSYt7E24vhvmZgl8cwta3OTI64XiiwGaW3av7+qYrMpYBy4IEiAUPAV+CQDiakuFHnAfS37YLbERcZ+K8NiH84EhXhMBI2aW/0z2L9ZjUZIGwZm7BN2RRwOAH8KrAEfGZr076FT/vIvsFyca2qZbnXDa5TgdDvwyb6srdxvBuyOhKRkzolElZHkqJa0sjAKC/DSnTFhCVkr3UqF7ApwsuDNKXCQHNib6zsJaYQeA76N25nBafnITLo/y9MrCCOqDadr1bG3ue77loEl6DkZQSfsXRg/nFfIFfk3tcHYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LxXgYl4wk1WBMV8soVWUC1F86zPnzSbRc43mEe8t0Ss=;
 b=ZDFnbOOpACs0B1XPJTaZH7JVvuduEZU/jknJAoyUlMsu5R+jlOIPOqVnk0+o9eGCfI0jJ2Ol5dkL8or1adnJn5CKTrKqLJ1cHZsNjV3o0Udz7SLtr7t3/DoLTAnS6I5hbsgUFAcSlr1sjcuPAq1SjAI/mfGSUgdZBXs8skJxBvb9LC8rEHI43qFinmFZsBc3oJ0pOTr8fsH++SL1K0gwv28D6WY99SR644fWeqrXj7ouj3rItE0KRor4rIY+oThjwiJj+wrlfcYF4k83G4BmyRJ5+MMmjR1pG/Bebo1EZpu3R6ND/TAv4HhDDbjz5LouD5RQfmrNmNgxzIKLFySWGA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by BN3PR12MB9595.namprd12.prod.outlook.com (2603:10b6:408:2cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 05:26:51 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 05:26:50 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 02 Dec 2026 14:24:20 +0900
Subject: [PATCH 02/19] drm/nouveau/fault: Mask off instance aperture bits
 in GV100 fault-buffer entries
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-nouveau-gv11b-v1-2-758af3553ef6@nvidia.com>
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
X-ClientProxiedBy: TYWPR01CA0008.jpnprd01.prod.outlook.com
 (2603:1096:400:a9::13) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|BN3PR12MB9595:EE_
X-MS-Office365-Filtering-Correlation-Id: fa9852a1-3c4c-449f-93a6-08df5034de3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|7416014|376014|10070799003|18002099003|22082099003|261009223027099003|261021121427099003|56012099006|11063799006|261021123027099003|261026121527099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: L8YVk0WQjLnfejh6FCnH05aiOF06JuMnl1qOASwqWCv5O0QPzDrxGsZB/6YsvAEM/+tMc7LkbQ/oWQrub+yHYDFU1yQD/UFX+FVr2ZGnJOQNGVWjWrz1q1lJWCA3OHzGeGnXRE3CzEtwCt6UXKdxgl7b/zTz6yEPNV0WsNtvB3tfTrapUgU00LNEoSwRV7C8EKu/VNzE6eA2qmc97SlY0LyOhnPY4/16Sbh1arwVZLnOv3st8u7Mjk7oF24CeyuLHVelPGQmyYDifty82kQr1+S6NCszmcfKzGKyA0hAbDBen+HxSXQLk5PQGTUmLzlbU+CokNpk3Is/Fx4tVjDYTTzlVyIr718Ae+8YhxZF8H9kE8C64kXnom8M4HrntbtZA0qKeTLUHTU/2bOVmkYjAb2Dd/r0GsPh5uFG54dZAryifqw4frrE+k7DzZgVHX2z4e1gQ+gzf7TwUXNZrCHzvImBtRJ4rLNVvEj+k+x5JHeFq4C5hdbMEnQVk9S6DYAfY/OtBfa8TCslL+gJzs3BnDf4dv9McEbOl+bykGtOH79DKCYB0KuhSyCcGsj/d//+WSumsezGoX+opexOiS40iCQPohDikvI6rrmglZea05lzBpzTzvO0BZepHreWangHzhJgV4WbneqAvT4G2hQDw5X0lmGOEeVVOfsGJrGUmGg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(10070799003)(18002099003)(22082099003)(261009223027099003)(261021121427099003)(56012099006)(11063799006)(261021123027099003)(261026121527099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SVdUQXU4c2d3aDdTcEgvQWJaZDZhemthU2FYdVExb0RpV0xIS1U5c2tnV0FW?=
 =?utf-8?B?SlpwWXBobDYyUUNyWXFIUkUrSWpGemo4ZEdKT2pIU2FkbzV2VDRlUXFuNzJE?=
 =?utf-8?B?cUtjZk44d2pmSzJ1dkZmVDZCMDR1THk2eUNTZVdHOHR1N2RFb3YrU3p3MHF6?=
 =?utf-8?B?NThxZjVFSjlEK05SbTM1UWVVSkFVWW1CMnhVejNLSytWUWV1MHRJM2NZVm5D?=
 =?utf-8?B?ei9YbHllTnpHSXFuVXluaTc4UW52VFFYWFhNMVhURitZa0poZUZjaERTZ2Jx?=
 =?utf-8?B?SXd0aFJWZytRU25rRkdWSGNkUGpFYU1FRmxnM056U0puQlZyZy9JcGFYN3BX?=
 =?utf-8?B?TzZOaFBIQjVkbTNucU9obDZFK0pYSEI1bVVzbVBTcXdHZERPeU8wRVZLakJX?=
 =?utf-8?B?VFJyL1NXNUwrbWxGL2hMVU9ucXB1Z0ExYTZSNkh4TkZLSGtaVzJ1WEU3ZFcz?=
 =?utf-8?B?MnFjM2R4OU4ySThaQUcrR0MzOXN6RGVDZ0tKb2QyTlVYYnlsUDN2NitFcG1K?=
 =?utf-8?B?YXpYS2JTSnhHODR1V1ZDUm5kblJ6V256MmVJTFVnaFpyRnJBOHF3YWpmclBB?=
 =?utf-8?B?ZHZabkpCMGUzcHJGTVlFRnYrdzJpVXYxWm9EdjRWQnBqRUtVUENxelNiLzgy?=
 =?utf-8?B?Z2V4dW9HNFpUd3czaUI3MHNHcnZCek9JMzAwdTRhUnNuQlBPc1U5V0x0WDlt?=
 =?utf-8?B?QnRIemFRY0d2UkkvclF2Z0U4M0NXYWhpbGxmdWlGS1QwYVRDVUR3RkJNc0xG?=
 =?utf-8?B?UFBpbWI1bnpIKzV6R1ZrL2lQUGxOZEFwNnJPamNzY3U2N1pSMlFtRDd4c1ow?=
 =?utf-8?B?UjI4Q25KSXpSZzRUSmFieURaTzZNekRjQ1o3b2JOTTdkdVBTZDAzRkU2ODg2?=
 =?utf-8?B?OTJmUE9KaXprN2tna1MrMjZ4QjZ4V0VNNENCRldHdi9CN2pnZzlWWTZoQzh5?=
 =?utf-8?B?Rk1SN0pzSlMwUUNsT3Y2T1IzTHNWemVVSFhHZ3lwbzMzRFljZW5XUmQ4RG0x?=
 =?utf-8?B?NTRweTVGa3J3dE1pZzNSK3AzcHZSeWdjenVIR2FLeExEM2dHY0V1UFRNS1pO?=
 =?utf-8?B?SDBOUzk0MGMya0x0SFIrRzQvSzlnemVKQytjSGFpclNXMU9QcUFVa1pONFBY?=
 =?utf-8?B?TVlhN0tSbUM1cjI3RnNKOHNrczBOQyttbzNyb3M5Q2h2WFVNV1cyRlBCNGtC?=
 =?utf-8?B?Y3ZqUzlmQ09hV1RvR2swaFRaeEYwdGd6dGFHdUtHY1hJY1ZiQWl1em5vVkkx?=
 =?utf-8?B?NFkwZ3VYVER3aHBXcSsxRDRYNE96NlV5RWQ1a1RSNlJxQzhGQVlwRW16N0dL?=
 =?utf-8?B?ZSsxbEQ1b0UydHh0WjYwMys1N3RQMWVHWlk2bENHZDZYZnVsNjMxNzY0OWtu?=
 =?utf-8?B?cERwbkFOQ3E3bTZxb3BETDlhK0gvMHNqMGhLaFE0bU9JMHBMbCtoSk9DUGpX?=
 =?utf-8?B?a29pQkJqd0ZUS1dSVWdJcmhDK0V0TlVqYlBHN2J5TllaeGlyM054MU44UU1G?=
 =?utf-8?B?NWFKL2JjcE1Wd1lSREpPL2lld3psYlFPZkdrZkp5YWlKRGc5TGx6M2pRQXhP?=
 =?utf-8?B?WjhYTmZMclk0MGtCNUN0R2VSQmFvTGpIK2ZJREdnb2JyQ0xjVSs5TEF1SVAz?=
 =?utf-8?B?UFJXSUl3dGlkVzdORlg1MHp3VHI1R0FieGpodk16ZitGdmt5aDViUmJGdlNB?=
 =?utf-8?B?UGlnOVdYWGRNNnk4VVB4SlpJTG9tN3k2RW5QZXo2STNXdVd5ZkVRaWNKU1pM?=
 =?utf-8?B?Z0w4dHdjcXFaVlBGQW8vRE01dTFnVmFRcGJNNTRHclVhYUVYeXIvQTBGSkto?=
 =?utf-8?B?MU1wR2V5ZGpxN3dDVGRXcW5CZjlJYU80QzJIVWZXcm8zeXAyVktrL0prWFQx?=
 =?utf-8?B?TTR3SXcwQUhWckxUdDNheUtYaEJlOVpMSjlsNVltSnlVbzM3QzFsc2pEbitu?=
 =?utf-8?B?eWxWRUQ3S0VRa21Ja1o2ZGs5dlV3Y2w3MFcxQXFXWmtIM1ptRTdSM2UwS2Y2?=
 =?utf-8?B?VWl5UkJTVElvVGFQZkNJT2lFK3ppN2JwVHVJbEZzQXcwQ3pBYjV4UkpmbmI5?=
 =?utf-8?B?MXFZcTRndHlJNmtHaGlMSWZRNVJZVWsvM29qMmZ5azJ0R0xTUCtydFVZdzlQ?=
 =?utf-8?B?c3Yyc1IrK3ZwK0wxVHpFMmhwbzRJYzBYdFZxUlNsaDRqSFhtL1RZckVsTE5r?=
 =?utf-8?B?VFhlYUFMZTc2UFkzWkovZ3dlSjg0YTZTZnM4dC9yKyt6ek56SE81bll1RlJo?=
 =?utf-8?B?ZjFWZDdZeEtwVkg2RnFyUUVUbks1MU5OVFUxb0xrMHNqdE5MQjJtQnkwa0hy?=
 =?utf-8?B?cWh3TGZtM0lqLzFlaVg0TldCQ25IcXhFQUprd1hmRms0V09sUVlXdi9QNUR1?=
 =?utf-8?Q?jSzPwdYga+9xSqVlCDW4tLAy9B20kxMqNxbqqNVe4k+ql?=
X-MS-Exchange-AntiSpam-MessageData-1: V8MSWykOT1Ruxg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fa9852a1-3c4c-449f-93a6-08df5034de3c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:26:50.8082 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sJyzxpmhB9vXwSLPsGcXztEVCGgIKkrgazEwX/LCXKwPYUh9LwmMdH6kHElKEVhM+S70OnzEshjwu8x9qkpLAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN3PR12MB9595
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

The low instance word in a GV100 fault-buffer entry holds address bits
in 31:12 and the instance aperture in bits 9:8. For a channel instance
in VRAM, the aperture bits are zero. GV11B doesn't have VRAM, so the
aperture bits are nonzero, the value gets misinterpreted and
nvkm_chan_get_inst misses the faulting channel.

Mask off the low 12 bits when assembling the instance address.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
index 47e34943b77f..1acf402a5735 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fault/gv100.c
@@ -57,7 +57,7 @@ gv100_fault_buffer_process(struct work_struct *work)
 		nvkm_wr32(device, buffer->get, get);
 
 		info.addr   = ((u64)addrhi << 32) | addrlo;
-		info.inst   = ((u64)insthi << 32) | instlo;
+		info.inst   = ((u64)insthi << 32) | (instlo & 0xfffff000);
 		info.time   = ((u64)timehi << 32) | timelo;
 		info.engine = (info0 & 0x000001ff);
 		info.valid  = (info1 & 0x80000000) >> 31;

-- 
2.56.1

