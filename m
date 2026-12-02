Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6E5606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 12:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=AB1SRdyM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 177F210E1BE;
	Wed,  2 Dec 2026 12:07:45 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2AF610E495
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 12:07:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VT/JlmaSew7C9rvg1QO8ipi93J9Pg5MAFByCx+eAKJSzTYtj9el8HeqkI+Vn/zVH08FTM2fCosAwfDPKdgqkcbDUEI+G8vuhiUbJewEFXgBEpW6nXvGiASh6xQ1oOyUtUYYbZRuoDedvXevtkx0glc3vvjrBiTW4AowiWM79aKXzkPQP/HR8goupBJhp7qiOJfsRVCo/1b8uRba+t857L7QGXOps1R7Wbi5e/1Zyv0qyhF1fyQowyrXm2AwgUV0DHTZe574LzTcTYP9PnwRJ24MMG9l9pyNExFnjr3knIkhTyyJ0Mk6aGxjh1xUNZJ80OoV+jZHSDT2HJbv/62q37w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2nTaTFOn367H6hHkq0UvZRYMc5YYAKzqhSU1+yAP2uI=;
 b=Mskfo4cLYtsZMC2Gs1BoCN3pLSwzQ4r8SNJ+jdkEBUTAilVSunJbM1Elkp8RJBT0hfBQWJNHRPmVY15UphP0qNwADh/LTBuo25KMTXda0yEk+Rsdi8wKAaOt4x7jZuXcRlDWw66FHpXAikGF6SXFAu8Lg8lPDYok7i3gA/Xm1Lymi4LfZ98ILLHaj4a575oQ6uRZD/brv+zN9ang64BN+KvwYxKlZd415ImUTlk+WAQvXZnj0Ldc+F04aBt7Ox9Dwm0x4QHMbT8zApKTHjLE7+fV4K4Y+Bw1kyiMnWsymth00MPFL9QV1Z874Q02Ahlwq6xEIjeQxjZtY4v5xo5bZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2nTaTFOn367H6hHkq0UvZRYMc5YYAKzqhSU1+yAP2uI=;
 b=AB1SRdyMf9MbdulYTltTgFLS6g6Dt6K7+U5MiDXsqQGkdZcDRUq8MxUARAcq8r4eYbq9GvZJU9KcljcsVm/2jBS7TgkLYcCTb4Ph4O5IVnCYQe1zZw81Cq+e4Cn/Q+15cTHBVCgq82qT1cU5ph4IMqXkugN/UxEjxYE7k3JK6LtuA29GhHLrFUXa1xTZJ4WKiPXcVTM31alXDm3+6Gn5bIMJBJ/XNhLYl0uI3n49Ampg9YCUOQDdtcZm4KmSlNkzTZ2uiJGoyJ0L/46hLwm1fsFS5sLdAcrxIfGujj5Ar/KLuWbon8q4+OeFe5S8WYkUVxKPVGkhoYKgNv8K9falvQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DS0PR12MB6413.namprd12.prod.outlook.com (2603:10b6:8:ce::10) by
 SAEPR12MB181460.namprd12.prod.outlook.com (2603:10b6:802:200::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:07:35 +0000
Received: from DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa]) by DS0PR12MB6413.namprd12.prod.outlook.com
 ([fe80::e82a:6673:4142:37fa%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 12:07:35 +0000
From: Eliot Courtney <ecourtney@nvidia.com>
Date: Wed, 02 Dec 2026 21:06:33 +0900
Subject: [PATCH v2 1/7] gpu: nova-core: falcon: factor out the wait for the
 GSP suspend
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-falcon-v2-1-33ed73a20796@nvidia.com>
References: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
In-Reply-To: <20261202-falcon-v2-0-33ed73a20796@nvidia.com>
To: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Alexandre Courbot <acourbot@nvidia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: John Hubbard <jhubbard@nvidia.com>, 
 Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Zhi Wang <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Eliot Courtney <ecourtney@nvidia.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: TYZPR06CA0015.apcprd06.prod.outlook.com
 (2603:1096:405:19d::25) To DS0PR12MB6413.namprd12.prod.outlook.com
 (2603:10b6:8:ce::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR12MB6413:EE_|SAEPR12MB181460:EE_
X-MS-Office365-Filtering-Correlation-Id: 426496ee-d230-4a96-6980-08df506cd999
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|23010399003|1800799024|261102123227099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261022105027099003|261026121527099003|261028144727099003|261021123027099003|261026140227099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: m2Jj29IngG+yn2OIDJY2iRjDZz7VtSvgwraCTFH07DdvpzxUsBo6DjFA+MX8NNmh9GaPdbTGrdZUnugfxswOshF7wnqKd6xnPrypx4Pwz9mBpyNMbPHCd3ayhhHK049vTaPWJrUayTpd2PCpNYtmaLA+x68l6qjSAqpwmtbDDQ/8LZVXsDDlRCJpGTDn8cgsu0f+5i7craonHzEVVUPkcc/A/Lc52zxRbB0LoPrGtiYMR6h9e5C8pWFCoh9Jb/o8hlpwSgQbmygRE9YF/faLLuABSV/dPdfSVeKSSi8LP2XfSrfQR3q4dp5G47R0RnsFCWt8u8Fc7CGBwGPB0YnlktGJmsZLrtdNF/aANptmDwSkDYeEAoVJGlO2qE1IR/GPCfuWz3aQFkW02/Hptuxs/f4asrAXQZr3qinIVNQantamFk33QEx3XAmes9p4H9UPCIHOBruVq8VMTOK9GElTb01eajYTmElBLFQOZmKI0OL4lxwBRtfCeziQQFdwrMyfn49DByewM/E8+qeS5GxiiMoTfh68LxpgqGMZ/bBahZ8CT8r7awPNBR8uC0HQpFC00ehPaEGKBcS6jQ8okP8wmbbCavbr5mgYsFnJcvmKIY+87pcH93sSs4zj+zpqTnaxu/oJDWkLNHV7t2jDNAoMb7jCrdZFq9NzoYQhR7eiT/U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR12MB6413.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(23010399003)(1800799024)(261102123227099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(261028144727099003)(261021123027099003)(261026140227099003)(18002099003)(22082099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WERQSkxYQkFya1VVLy9neFhNUGFVT1BYcWR1UUpxUnp4c3NuTjI5QWJNVkRY?=
 =?utf-8?B?aUhhRDVHR2tTRWg2bUNwc1JubEk0K0FHeEErWXJTYWZvdlAyUy9TakloNGZT?=
 =?utf-8?B?TDg4Zk1MYkc1ZVd1RDd6RS81b0xsakpxVEJDNnpuZWhGby9haXJycjk4YjFk?=
 =?utf-8?B?aTVZeFJRaFhhS2F2Um8xT1NFY2thRE83aVZ3ai9jQ2VrYUhDdVhBbDFWNWs2?=
 =?utf-8?B?KzNuM251VmFQc25DTkJiRER2UzBKcU1Vc1NXV1V6Sk5HOVowc2NjMUMwWnpP?=
 =?utf-8?B?SmZwL1k5SlNHT1RrL1FCWHQ0Qy9DRVFvTC93UVVsYjhlWEkyR01HWEplNHVh?=
 =?utf-8?B?dW1CRW9TUGk2RjJWa2hZUTRJNVNBa2hJN2I0UjM0aE9ic3hWcGIrV1pnWCtD?=
 =?utf-8?B?MWhOa1d6THV0R0V5NmtxeHI1RFRlU1NRdTZzMGpkYWQxcS9hbFJJR05ISC9s?=
 =?utf-8?B?SXNpZWR2VmZRT01GYk52Q2VZUVhROGdDbnN3cXdhYTE5VklWOTVJQ2NudFY4?=
 =?utf-8?B?MDZWVzBRbjVpazVsU1VHNU50LzcxbCtQYkQ3czd0M1FDM08rSWxOMWlSNC9G?=
 =?utf-8?B?K2ZvS05qYmVMODE4TEgrWms1YUZVSXFqdnVodXlqZ3pOdkdyWTRUZEJQK01a?=
 =?utf-8?B?a0paM0RjbkZJMTJGNkYzd3EyVmxsSmdDWWg0THlsSEFMVWp1dGJBTXZTZUVG?=
 =?utf-8?B?K0NpL2tOQVNCYzN2ZHJXeHM4L0hEUmlSVW50SlN5V3d1Sk14ZUhwbGpUK3g1?=
 =?utf-8?B?VDQ3S0xyOHFPY3B3YllGQzJJTWxONnRiQzJ4L1NNc0VsOUpONDM4SndXRTNi?=
 =?utf-8?B?N3Zpa1VjM2FvNlVMOVhoWE1jaFFQaFd4YUlueXlIZU5BNlJmZDRNeG1PQWVk?=
 =?utf-8?B?djdRZ2JzR0RQOUk3NkFPbE9DV0dIQnBLT0NldzBLYVJUTitVUXFmZ0tLekZt?=
 =?utf-8?B?Umlvanc4aGREb21wRDlFUmVuWTRvRUhUUHhWcEQ5RXFNd2VJY1ZSOGRYbm5o?=
 =?utf-8?B?WVp6TzlZejBGeVdjUk81R2c3ejJnWko1eEtySnQ1a1ZvdVlCOHJCM1lKamtq?=
 =?utf-8?B?Tzc1dVc4YmpuNUpzcWw4ZG8wbnIrYTR4S2dtLzNINnN4VXhydkdkTkdYUHJB?=
 =?utf-8?B?eE43Qit4UXk2bjhrVDE4ZklvU0tVaXNmdFdGdUpUZWZCcVd6UEFvTTRMNDRz?=
 =?utf-8?B?LzhkbEV1QkJ1bzRXOEJwZDlxdjNRR3plbENsb3ZKUnFPTUlxRTVhU0FabHJE?=
 =?utf-8?B?U3p1K0pYMnNLV3lSc2t4bVMvQ3lzSCtia1RQMnQxVFhFK2pmTVBKTmZ0VmlO?=
 =?utf-8?B?NjhjREtqa09vME9OaTBEdWJuSEljcng0RVlqOGtheXlFWHczcHBxNkVUdkJl?=
 =?utf-8?B?RzRLN09ZQW9mNGluOG9TbGtXempIM1pPOFZPVHVzNW1ZV2MvWHlNL3JUakNQ?=
 =?utf-8?B?ZWcyOSt5TG9xdHRPbWw3UWpRMGRRZ0F3ajF4U3lyMlhwS21oU081YU13SUFG?=
 =?utf-8?B?ODREN3VEdUxHLzBkN3luTXI5OHhqRUNkVTk2Q29sN3ZhUU55UnJiS0Z5OE9n?=
 =?utf-8?B?Sko3cFByTGVVREw1cE5WNk9EZmcyTHFKakxIYmgwaEErUDNKQkRrN1ltbXRw?=
 =?utf-8?B?UURxdCsydnptTnIybmlwRmYvWjFlWXVsQWFSQUUrVlZnRE9YOUthSGpPaXNw?=
 =?utf-8?B?aHB4bGVhMDR6RnI2WmQ0OC9JdFpGMzNDQUZJOUNxcDc1b3ArMXRKYTNaTUxi?=
 =?utf-8?B?ZHFLTlNHVHN4NVpLSENqSFdsOFM5dTdKc1VzWmFHeVRyN3laUk0xeWV1VFpY?=
 =?utf-8?B?N0w0VHo3VmVORDlkZlExTC9URmtGa09CMTlZWVl3SnE4cFR6ZVkvTmJpRGcw?=
 =?utf-8?B?V3M3ZWZ4eC83T1VvOG0vRkRmN0l0NEdHNHJXVVlFNDloVmIyM2lhRWp1ZGJE?=
 =?utf-8?B?K0VjNEhLZ09FSGo5bkllS3laalgvaVVOa0tJSHhXbzRFcHNTRFEwdDBwdk5k?=
 =?utf-8?B?UG9EZk8yTGxNSHpkb3ZkdDBsa2owY09lWjRRZmk5VVliWlVjYU5aZEJDbEkw?=
 =?utf-8?B?WXJMRXVsZXdJRi9CTkNHWEZ3MlhsZWR3RTB5U0NGeWhQbHNkMktjSkRZOUVh?=
 =?utf-8?B?b290SE9vejBXQnRDOW9YbGFmaUFlVlZuTjdVUWF0enlhVW1jU2pjcmJxTTRV?=
 =?utf-8?B?YXErenpDc3JHUjNLWWdyOGkwUUVKSERlNlYzVzh4MzlGcGVJTlVKM0tNelMv?=
 =?utf-8?B?OUIwTFE3aTVHQm9vRjdzZ3g1NlluaTZLNUQ0OURFbk5OczRydFI1RFVMN1RM?=
 =?utf-8?B?LzE0TkRzejBNVm1TV21MRTMyK0NuamVCVTlqYVBDNlJKcDFSRTNTS0V3VmJE?=
 =?utf-8?Q?5ZCoyYhwOCRDLhwgJMkmIqc170V7V9f82rgMfbdGLlRgx?=
X-MS-Exchange-AntiSpam-MessageData-1: OI1Gdy95UcbU5Q==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 426496ee-d230-4a96-6980-08df506cd999
X-MS-Exchange-CrossTenant-AuthSource: DS0PR12MB6413.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:07:34.9356 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vzMj7KlYbNHGQ4hGwlC7Aji+axJ5pU/ZJlVW/suIEDMkl2pQlNhjdkKNOvbNPYylUN+YPatvRLW6q4TJaFxqTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAEPR12MB181460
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

From: John Hubbard <jhubbard@nvidia.com>

The r000 boot protocol requires the driver to wait for the GSP suspend
bit after each load-and-execute event, as the shutdown path already
does.

In order to make the wait available to the boot sequence, factor it out
of the shutdown path, into a method of the GSP falcon.

No functional changes.

Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
Reviewed-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>
---
 drivers/gpu/nova-core/falcon/gsp.rs | 15 +++++++++++++++
 drivers/gpu/nova-core/gsp/boot.rs   |  8 +-------
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/nova-core/falcon/gsp.rs b/drivers/gpu/nova-core/falcon/gsp.rs
index 54247691b53c..2ea28fa53db8 100644
--- a/drivers/gpu/nova-core/falcon/gsp.rs
+++ b/drivers/gpu/nova-core/falcon/gsp.rs
@@ -54,6 +54,21 @@ pub(crate) fn is_processor_suspended(&self) -> bool {
             .processor_suspended()
     }
 
+    /// Waits until GSP-RM has suspended the RISC-V core.
+    ///
+    /// # Errors
+    ///
+    /// - `ETIMEDOUT` if the core has not suspended within five seconds.
+    pub(crate) fn wait_for_processor_suspend(&self) -> Result {
+        read_poll_timeout(
+            || Ok(self.is_processor_suspended()),
+            |suspended| *suspended,
+            Delta::from_millis(10),
+            Delta::from_secs(5),
+        )
+        .map(|_| ())
+    }
+
     /// Clears the SWGEN0 latch in the GSP falcon.
     ///
     /// While the latch is set, no later message signals the tree, so a caller that consumed a
diff --git a/drivers/gpu/nova-core/gsp/boot.rs b/drivers/gpu/nova-core/gsp/boot.rs
index a45f2b21a2ab..09ad11ac74cb 100644
--- a/drivers/gpu/nova-core/gsp/boot.rs
+++ b/drivers/gpu/nova-core/gsp/boot.rs
@@ -104,13 +104,7 @@ fn shutdown_gsp(
         cmdq.send_rpc_command(commands::rpc::UnloadingGuestDriver::new(mode))?;
 
         // Wait until GSP signals it is suspended.
-        read_poll_timeout(
-            || Ok(gsp_falcon.is_processor_suspended()),
-            |suspended| *suspended,
-            Delta::from_millis(10),
-            Delta::from_secs(5),
-        )
-        .map(|_| ())
+        gsp_falcon.wait_for_processor_suspend()
     }
 
     /// Attempts to unload the GSP firmware.

-- 
2.56.1

