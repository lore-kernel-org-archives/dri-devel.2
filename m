Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88FFC606A6A0
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ZOzaH5y3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECDFF10E5A1;
	Wed, 16 Dec 2026 03:11:52 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013000.outbound.protection.outlook.com
 [40.93.201.0])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3007E10E5A1;
 Wed, 16 Dec 2026 03:11:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZlZxjOiIO1CxuaraAGa5DGeC2YY/GYhDxt4tCuMZbXmZgEcKCmFJxaeghazqAZ90jFGDarpjXd+EU4v55Z0a1OHeXbYtmMoAg3KmsErnf62sBj+MwjHDPBOcZP2PWcOT13+s6X42nmW50fgUXuuYTYBtfCcDChUZZuFZNrum+WOUL0osLfz9oEx/Vg5awtfH98e5bb31RK1xSe414QJ+xygmYsqXfmaFvrJ6gupRFCTOZrFiRNuheLxMFI2rd1rpxLVnW37oUDTmgOYZFfde39vCeoBX4/YHSSggG1lKtTJeZm8PVvAq4Kzu6jnUqXGGD+noXP4/bUPhuY/XzFrUOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZvY4AZYqF14t0wVlnHsNV+EjpEoNiBaddge8XrA3LP8=;
 b=UoswLZhLBii4mSUHTdowk1DAWvT7AnvOZPgbPl8yJ6SYmkS47DF9b2Y4YyYnhXrlgpq7k4gcyM639DqbE9IhiRbFNxcfopCzo4yfJO+Oii1GMRguAxVq5hTH8abJgvw2AsxLs4gs1hj0V5mKh3qSdfJx7bAEgjYocFwoPDJMkZx43kkZMrDt441Rvt6jm/rybguRwtm6luW1sRNRMwK0vEQOOWMhVmihe/iaxoaJjrGg+d1YvTj7qXnaCaSw/j6JHWkf78hM7zTGl8hYZi6X43tECVAIfg2HRX6h4B0oK9wizxnlFW2f0wXJvXAEiU1OXyFkIIlPRDVczR+Xzl7cvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZvY4AZYqF14t0wVlnHsNV+EjpEoNiBaddge8XrA3LP8=;
 b=ZOzaH5y3RKQ+Od+KnvTLNT26MK6PkweVqwc0MezuTyAHIh9ljCu0E8ZCWivfSN/cVlOMsHM8f4TEvr73RryA/jYTYjub7Haa0nssPxdY2EU5iuBB0/+ZWTTGej/RHZSFh6HhAxIDFbTOn8ERz7X1+V7ZhsUMoUZuJYxuNkvdnh0V/f9Jztc5td1iRHkH2zDNPNh9komlOGgo+7jhzIXtC0elVij/CdocMhS3eh43P3gXXjeg3PxGa3zpaVSyy/g4aB6X1FM1VJ+oUqCSLUm0FU4q1eU1oWzprn9bu0FWp+emGqcWLcJRIy1l5iCqDJqbNYpDas0U/gOVySew1W6SMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by IA0PR12MB7649.namprd12.prod.outlook.com (2603:10b6:208:437::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 03:11:41 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:11:41 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Wed, 16 Dec 2026 12:11:22 +0900
Subject: [PATCH v3 1/6] dt-bindings: gpu: nvidia,gk20a: Require the fuse clock
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-nouveau-fuse-clk-v3-1-9985d8d6ced4@nvidia.com>
References: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
In-Reply-To: <20261216-nouveau-fuse-clk-v3-0-9985d8d6ced4@nvidia.com>
To: Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Lyude Paul <lyude@redhat.com>, 
 Danilo Krummrich <dakr@kernel.org>, Sasha Levin <sashal@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Aaron Kling <webgeek1234@gmail.com>, Diogo Ivo <diogo.ivo@bootlin.com>, 
 Svyatoslav Ryhel <clamor95@gmail.com>, 
 Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: OS3P286CA0077.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:201::20) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|IA0PR12MB7649:EE_
X-MS-Office365-Filtering-Correlation-Id: b25a3252-00af-45a3-80e8-08df5b224e93
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|10070799003|23010399003|366016|1800799024|261021121427099003|11063799006|261026121527099003|261022105027099003|261021123027099003|261009223027099003|261026140227099003|921020|18002099003|22082099003|56012099006|261102123227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: tF8kvQtx7IiEVY7ye3Re28rgTh3+GJJLg9qzMo/jkusSA2HlpSJnGxFAcItJDl0YroZ+RNcAmlzfh4dIcrFUWRvv4Z2SqGZ9MykvHPeucr2upusG790iDj/qtrZN58olwCYVCbbYCnnqdNyZ+eJRt/MDR21Gy1BsHHaZoWDAn5kbvSgRqLzF9nXOsT+mFDhDhMuwz8nRIJEFem4CLcMIqYlJaiewCqTM92jLv6ohiJcE15+z4NhCsj1Cbm5itp+eTmZu5IR5/WekOCDqtJl3t7GDjX/GYFzbDiJ6jzU7XtOi+LpgRz9U9GuVTdljKTpXQzxzyVUDwFEkNl5TZG55xLaiB/6XIuVVcogEYYPY0xv2fY1Uoixt3TJJ3jERrHlx5nHO/hayFqZesOHpy4R1irkEAj1lduhGawW7++7qJK1dTfBJnKC1LS9069Qvd35+Nuv0j3ApqRwTOTBOBaBvGRooDIznUulhoavuHU6vf28mUkRdHVeLU87OOT2+/WomFvUGU2Ow2zPWgUAuLtRdVrNS4TfeL912wv1ZlIWRUEPrDkC2R/iX5xysLTpuxbCok6C9atBAityFCPjY4iingQkvo1loMvb34+Ie7ooFbykklDvqC7jUwXUXD8Xx19r4P4/NzohCEOUTbOlxjj4zPIopiE870NqFvxsMcp1wI3KX72DKpwlXqkB1BdIq3l5B8pWnDOZhHfW5zE4zOqWGiw==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ2PR12MB9161.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(10070799003)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026121527099003)(261022105027099003)(261021123027099003)(261009223027099003)(261026140227099003)(921020)(18002099003)(22082099003)(56012099006)(261102123227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?amp2NjZJNlc3VVpxTllra1djajI3blZkUllON29GWXArS0pYL1RlYjZKaEln?=
 =?utf-8?B?ajNYRGpmaVBDWHVHcitPMkU3UDcxTmpCK0Y0NEhEMlZkdkNJa2N5RW8vUFFj?=
 =?utf-8?B?Y3llT1dkZmRYM21KLzVRWWtFUjQxZ3I3TDBPSFRlNWlxYjU3MmZXMEJNTDl3?=
 =?utf-8?B?TVNrUCtObjQ4WDQ0Sjl4ZUR0Ti9HM3BEczUwc2YzU1BkVUFKdW12bnlSWDRw?=
 =?utf-8?B?Y0o1bEd1U0VLUUdtekF5cjhDa3d6UXIwSWprdEErSzZTWkZ5eVZBUXBYVEpB?=
 =?utf-8?B?NEhZMTNOeVRKdkFoaDZEN2tFYmwrdnNoK1RwdXdBbjY2eG5tQndFa0lYWjBz?=
 =?utf-8?B?MnZoNS9ZeXZtM3ZsZU05K2w2Z1pJdE5qT0p2SjZ6Vjlqc1JlU1dHY0tCOHEr?=
 =?utf-8?B?SVBoNXcybXV4ZkZFcE1WWko5c2VEd1lobzByMjlnNFI5cENzM2xpWm96SlZv?=
 =?utf-8?B?TkVLcG9BMThtUHpKOEV6OEgvU1Jmdll6RVFSRlI1NXl2ZzQ0Q0ZWcGwxU0Va?=
 =?utf-8?B?OEVFNzQrdjZaZEVzOGVzRFk5Y1NvZUswbytLZkY3MDU3eFF0OWdWK3N2V0Ny?=
 =?utf-8?B?dHRhZkdxL3ZUK2RmY1lhSXpOUVdHYnhMR2h1UTRQOEhpdzZuR1YzTnFDWWJu?=
 =?utf-8?B?eXk3MXBIS3UySGpSamlwRnhSOGZtaXdJRzR1TjladkRmWnNxazI4RzFJaTBv?=
 =?utf-8?B?YUZMaU9yd1BOWVQ4UDkzWTdvQ1ZzUytBV1Y3L0tqbGtBK3pjYVZXWWg2UlJq?=
 =?utf-8?B?VGdKUXhGaEh1MVd1eGpkRTFMWWNjSU5lSlV5RWprRFJsakdqLzlHa21GbGRy?=
 =?utf-8?B?K2NtNjFmdUNVVGIrTGRVRGpldHhTVXhHYytFanJTRG5heEdvSk45bStZWjJZ?=
 =?utf-8?B?cnoxenplREtvSVpGMlk5c1lpK29NV0JjNFVML05Oc2l2dWJ6dUZaSWlGQ1dP?=
 =?utf-8?B?anVHbm9EQ3hSb3JuL0NVVlpoUEwyVnpWb3AxT1U5d1k1WXM3WjE5TngzMFNF?=
 =?utf-8?B?dzhjOEtuQTRtQ2xscCtRSytnUFA1Q0JXU0VXNHN6djl2WC81V25vOEI1YWlX?=
 =?utf-8?B?d2VaMVlad0Q4UVdkRFdmZDVxenZIVmJDU3p6NldsUjFKeFMvNkx1cE5MVjFp?=
 =?utf-8?B?YWZRd3d5Q2dXZEFPQ1ZIRUJoZmQvWWlqODRxZ0UzVDNvZnpKVEptbTZocG5F?=
 =?utf-8?B?NkJTZ1A3RHVzMno0azhZdWpCTGswSjR0UWpKQXIxVHBUSFpQV1JmbHlJZ1l5?=
 =?utf-8?B?Y04xMmFPZ0JKMlFRV0VLQ1hZcDRabUFhOE9FOEtIdVB5VnMwQ0V3ZlNHUTc0?=
 =?utf-8?B?RkxxQVB6VU5NaFhEOGVxdTJJMy9MSHhXTkhLV2VFNXo1SU5vRFlwNEVMbmRw?=
 =?utf-8?B?UTJZVXUrRm1YYXRnUk8zWVZvYmNhc0M0dWc5TTdGUVlQM0ZzWGxOV0VLZk5J?=
 =?utf-8?B?dWErTGk0UUdwTExTVjZydVlvZmdiRXpNQlQreUZISWovTG00L08vNjhXM1Ay?=
 =?utf-8?B?TFMwOHlNazBuWmhyWDBLQmkwS05POGxKZURVZ1dqZ2UwelZ1RVhUcWo5UTZO?=
 =?utf-8?B?WHFjcVljNk5ld3BWd2FQWWwzM0dNRmNxS1YrdURtcTBuYUQ5VDVnZldwSnI3?=
 =?utf-8?B?dmRtRmNPeDRtN0lJbHQrNVkrYm5ibWdGQ3VtS2xpQk1jNUZmbityb0pXdUtr?=
 =?utf-8?B?V1Nzd0dIa3duWFVGZnZxdmUrdXFkVFBIZGtTU3gyZm9GNEZKV1VGYWQ0cFkw?=
 =?utf-8?B?R0c4cjNYYjFlUUdVZk92YVFJZzB4dERVMUpkSm5WSWl0TVdTaVhqT3BaK25h?=
 =?utf-8?B?SW1HSExQMEtNVk9vVEZFNU14MGNXVjFKak5yVTdGWURWdTJtZkhRZ2Vtb3la?=
 =?utf-8?B?WDhaNGlXQ0xlU0tyRzNNTWdrV0wrdzdJWFlZWTc0d21EclhsMzJwSEdCMjhn?=
 =?utf-8?B?MVBlUlB1WlhQU3U4QTNsaWU1WXUvV0hhYkVsZFh4ejdBZnIzQ2UzbUllTDNG?=
 =?utf-8?B?S0liWmhpNWNQaUh2UzgzQ1pvQTJnalRncEF2d2pzRlo2a1czWStVd004Mm9M?=
 =?utf-8?B?WnlFY0ZlcTdROEQzYmZQTEgvTHh3TTFHclRhTGppYlhWcHpwSUhsRDVwYnUv?=
 =?utf-8?B?N0M1aVltQ3hqRFVIckhPbFcwNFJzUUhWLzZjalM3YUhWaHppR01aSkI4N2Rs?=
 =?utf-8?B?b3E5ZGVvUUZWenZRc3dqRGRVYjNaVG5NOXhYOUdKa0MvWG5pR2NLMmxSdjBu?=
 =?utf-8?B?WHQwUDdHYUgrM0x2OEpBY2ZhQTdNK1ZGVWFsU1FSR25qdDB3REFBbGFVaCtU?=
 =?utf-8?B?OFl4ek1xcWRFWXZ0NzVrZTFMNnlUSWlmWTU4OVJ2MklwVEtrUU03Z1ZUZnVD?=
 =?utf-8?Q?tTS8YrqVD/Zr6PYUzhBC+TCR9T1CjrbFiKAPdaFgv2yjp?=
X-MS-Exchange-AntiSpam-MessageData-1: MNXA7ihd0CKc/Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b25a3252-00af-45a3-80e8-08df5b224e93
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:11:41.7571 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: M+RUsIehrPaEPisXGR0CEw/uU3KQIYquFjmxwJRgtv7pUeFPGNK95EFLF/ecZ1I+yKbAl3QT21msPjys6ECjpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7649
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sasha Levin <sashal@kernel.org>

The GM20B on Tegra210 often fails to initialize unless the fuse clock
is running while the GPU is powered, and the GPUs on the other Tegra
generations are expected to have the same requirement. Tegra194 already
describes the fuse clock for its GV11B.

Make the fuse clock required for all of them, and list the exact clocks
for each GPU instead of allowing either the reference or the fuse clock
as the third one: GM20B takes the fuse clock after its reference clock,
the others take it after the GPU and power clocks.

The nouveau driver keeps treating the fuse clock as optional, so device
trees that lack it continue to work as before.

Signed-off-by: Sasha Levin <sashal@kernel.org>
Co-developed-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 .../devicetree/bindings/gpu/nvidia,gk20a.yaml      | 54 +++++++++++++++++-----
 1 file changed, 42 insertions(+), 12 deletions(-)

diff --git a/Documentation/devicetree/bindings/gpu/nvidia,gk20a.yaml b/Documentation/devicetree/bindings/gpu/nvidia,gk20a.yaml
index 4d856a8b674c..2917ae9b4d57 100644
--- a/Documentation/devicetree/bindings/gpu/nvidia,gk20a.yaml
+++ b/Documentation/devicetree/bindings/gpu/nvidia,gk20a.yaml
@@ -39,18 +39,28 @@ properties:
       Regulator for GPU supply voltage
 
   clocks:
-    minItems: 2
-    items:
-      - description: GPU clock
-      - description: Power clock
-      - description: Reference or fuse clock
+    oneOf:
+      - items:
+          - description: GPU clock
+          - description: Power clock
+          - description: Fuse clock
+      - items:
+          - description: GPU clock
+          - description: Power clock
+          - description: Reference clock
+          - description: Fuse clock
 
   clock-names:
-    minItems: 2
-    items:
-      - const: gpu
-      - const: pwr
-      - enum: [ ref, fuse ]
+    oneOf:
+      - items:
+          - const: gpu
+          - const: pwr
+          - const: fuse
+      - items:
+          - const: gpu
+          - const: pwr
+          - const: ref
+          - const: fuse
 
   resets:
     maxItems: 1
@@ -86,6 +96,25 @@ required:
   - reset-names
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: nvidia,gm20b
+    then:
+      properties:
+        clocks:
+          minItems: 4
+
+        clock-names:
+          minItems: 4
+    else:
+      properties:
+        clocks:
+          maxItems: 3
+
+        clock-names:
+          maxItems: 3
   - if:
       properties:
         compatible:
@@ -163,8 +192,9 @@ examples:
         interrupt-names = "stall", "nonstall";
         vdd-supply = <&vdd_gpu>;
         clocks = <&tegra_car TEGRA124_CLK_GPU>,
-                 <&tegra_car TEGRA124_CLK_PLL_P_OUT5>;
-        clock-names = "gpu", "pwr";
+                 <&tegra_car TEGRA124_CLK_PLL_P_OUT5>,
+                 <&tegra_car TEGRA124_CLK_FUSE>;
+        clock-names = "gpu", "pwr", "fuse";
         resets = <&tegra_car 184>;
         reset-names = "gpu";
         iommus = <&mc TEGRA_SWGROUP_GPU>;

-- 
2.56.1

