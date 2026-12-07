Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E48A606A32F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=advantech.com header.i=@advantech.com header.a=rsa-sha256 header.s=selector2 header.b=gaAMXCy2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75A8910F481;
	Mon,  7 Dec 2026 16:31:35 +0000 (UTC)
Received: from TYDPR03CU002.outbound.protection.outlook.com
 (mail-japaneastazon11023099.outbound.protection.outlook.com [52.101.127.99])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65E6410F484
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 16:31:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ESE3Xppxkp2raORd8k+8tBCap3Q35MHHVRMIo6M7qNzxHWi7PUg9O4nprqu7d7GtSwD2YnD7r3MQPD717VDP7/1w+vWscouGNTz0JtduXEGflEr+RUvk2NNxFNZVDPMBHRyvk/iYpd0Qbgq1UQp9QjsKV9WSJjrQybFtToZo0haUx8g2PBPGyiG7oXUfWgCegh96+GC0lnq1ImI8jUYhKFLSrRf62y1DBd8/x+WadJ86NK8dWP5eOVZEweyEwsDGagf6DsbUXWLfyxorMxPmPOH6hNJJD0HJqLeKeJzorYot+W3xKkLbvvOb9Ti/L4v2B3u2mrkpR8ODKNJy78MaOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CzOsc0fdw8QaPNWQQI9xuuCi9Ghlh5FJki7M7waB7bI=;
 b=H3XOP21x2+9MESbTQJ95cwRzHFYWYRYUgnYnTDyOkUWniAfa4cQAfgeDFAoi3SYVKbuOFruoXWUbX4o5SibsTUArOhgHr59DOWRVpBcYwo/tG1KoWeYpzeYEZh3Xvq1f3yfy8UQuYClKpX3IBDLyznwCBSWJfxUwhKOU6DtSinUNXoa9BHXQfCQVD4sY46UXXbIvxeUN1FVeVFVyJfoUT6W+2vfhT4EcQrAjjMS2ISexqsTSyuaE/bQzwjxgUt2F8MI7BxKilagyh37hrAfBZhZ0uPUP46eh/V1lcoT6Qgb94DHYH7wEDmXpe5esMNZWZUVCKUmTE0UY94wr8vhN5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=advantech.de; dmarc=pass action=none header.from=advantech.com; 
 dkim=pass header.d=advantech.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=advantech.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CzOsc0fdw8QaPNWQQI9xuuCi9Ghlh5FJki7M7waB7bI=;
 b=gaAMXCy2JKD7AqOXR2VU/YwI4amnprlBQDpGdcSsEMXGcaFgDCLQcTebSe33ZRooXq9+syuSNgxLsmNAsXaCmiKzoBQOMBNh49rpyQ5RWtBk0lK0FGTQWahqxPxfwrHWUEvXF0JFvms4TOL/lbsvA++yKFNYGc6Hzr/npIxtPvcQTSkLu+o+0DOFt8sR1glgSUhi7CRZuAcL9nlZteMFWhBaofXEjpsCe0+Gm4bElMxXArdEj6mmeocuiDt3gCU+uGYz5xonkLVNj5EYeJTR+LQWuxr+WebZ6fPCGvdjuhJdTKtfO2W8fZSReTLzIf6HxgWHkaDgy+Koq/tEUQWmpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=advantech.com;
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com (2603:1096:405:8::9) by
 JH0PR02MB6777.apcprd02.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 16:31:24 +0000
Received: from TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b]) by TY0PR02MB7150.apcprd02.prod.outlook.com
 ([fe80::b4a4:8ef5:d8f0:169b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:31:23 +0000
From: Ramiro Oliveira <ramiro.oliveira@advantech.com>
Subject: [PATCH v3 0/6] Add support for Advantech EIO MFD series devices
Date: Mon, 07 Dec 2026 17:31:01 +0100
Message-Id: <20261207-upstream-v3-v3-0-edf087ac8ae3@advantech.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEbfFmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyjHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3dKC4pKi1MRc3TJjXbNUwyRLAyMDS9MkYyWgjoKi1LTMCrBp0bG
 1tQBNRBHaXQAAAA==
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
 Andi Shyti <andi.shyti@kernel.org>, Daniel Thompson <danielt@kernel.org>, 
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>, 
 Wim Van Sebroeck <wim@linux-watchdog.org>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
 linux-gpio@vger.kernel.org, linux-hwmon@vger.kernel.org, 
 linux-i2c@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-fbdev@vger.kernel.org, linux-watchdog@vger.kernel.org, 
 Wenkai Chung <wenkai.chung@advantech.com.tw>, 
 Francisco Aragon-Trivino <francisco.aragon-trivino@advantech.com>, 
 Hongzhi Wang <hongzhi.wang@advantech.com>, 
 Mikhail Tsukerman <mikhail.tsukerman@advantech.com>, 
 Thomas Kastner <thomas.kastner@advantech.com>, 
 Ramiro Oliveira <ramiro.oliveira@advantech.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4718;
 i=ramiro.oliveira@advantech.com; h=from:subject:message-id;
 bh=LPiif/DgpeEC1ymgjYq92ZmhXAPt/HLeDcVuTsB4StU=;
 b=owEB7QES/pANAwAKAc7t0Ke8vbAJAcsmYgBrFt9UmFDJpN0fL+c81Zo1V5dEsj8ADIzyF56AL
 cbdEAKmx4+JAbMEAAEKAB0WIQS1Nkng0ZvJmBKh6GLO7dCnvL2wCQUCaxbfVAAKCRDO7dCnvL2w
 CThKC/9WqQOBS4H8SFHB/YdrzxqMkEg21pw/eXACiOIZKAsF8/NpW8P+M72/xrwDR81f8Og5JyQ
 Tm+XYfiXJjfZSDMuEuvPom0XUhrKT5AqxY2kORzcHc5RggxEVHiNHby/Nmc/lPq/PSa0qjK3/IF
 9TYb7ERNLIBuxGaGXetIChIXBGUS2jhXtziUAqUFnWSjBK9AOqJwEyTyvLsbmjWtYpk/mKvt3Uj
 S7cE8XUmVuh1o7HBXzlZznBOs7j658yK2sr2wiMbdWm2o/ps7JQi5J0bw5xAy1eW9RSO8EF+ENn
 jDQWGcNIWqQMULylWY/0+zxGYf0zVlJYuLIYjucX5DZys6Ux4Xhg2v+HDN3rYct5Zrf14lfbm+G
 3eG5VsLuZ3Rm3QAEMzRBip95nNtUFGzGnkwbTjnA9lCvNireJyHxajQnDZRwC+Vt6uIf/kD5XLy
 c3wVCwzGku+dMGTMnRrpM/0dISqhEsRamUJYO0T9IGwPANkpwgJVCSbhHuozMV5gBptHM=
X-Developer-Key: i=ramiro.oliveira@advantech.com; a=openpgp;
 fpr=B53649E0D19BC99812A1E862CEEDD0A7BCBDB009
X-ClientProxiedBy: FR4P281CA0179.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b7::9) To TY0PR02MB7150.apcprd02.prod.outlook.com
 (2603:1096:405:8::9)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TY0PR02MB7150:EE_|JH0PR02MB6777:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2a5ef2b-369f-4acb-a902-22a0deb2c0b7
request-id: 0dd5db8d-b5fe-48d1-382d-08df547f887c
X-MS-Office365-Filtering-Correlation-Id: 0dd5db8d-b5fe-48d1-382d-08df547f887c
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|52116014|55112099003|38350700014|10067099003|261102123227099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261026130827099003|261026140227099003|261022115727099003|261026121527099003|261026135527099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261009223327099003|261021121427099003|261021123027099003|261021135927099003|261021130227099003|261009223027099003|261021133027099003|261009220027099003|261009221227099003|261009221727099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lRSOsv3IURTnzYJXt9BkeWGVQd1B97x3tHtdfD3yXNPkWmhxx1Q8h7bsCndLJb+1/G5w/aIM1vVqf8Iu3QzWv9cOFUbqXF15/zGVJ8VjQC68qPD6Ifl22cxuSM+4p7tP1mx8lm985geY7pHCwhRkpfrFyVJXQn8gLfo2GEgTLAPo5ov/GgtUhzY8id+JDVmR4HEZJvhynuyzr0rD54ohSKn8Ut/CEEQEnUFbVjt6VHpyJ8byOTIn8/sSfpz/uP4Ztlk0RkZDBOcVpsUnAB68xrUza9SmNkWQyr4UTKLfyJeTZlvGfC/ZYGQDN2JeOSBysbdo59EmfeH5bQO7cAKE82Ik4s/MgLeVErUhDKVxzNeyOL64FSj/BA5uB1yb31wEfNSERbw2Fa7UVGSv46Lj4eSQljTZrduIsN+btZcElNGv1YQ1oDgwtWTy3eRyKMqjCEaKmrDlb/t9zh5DNAFa0ehAtf8fF1+WLXHvT74LFd8f+/hRoZ+OcjfRuymMslnY+ogCvUyQ4KVjqffXb85Vf6JHopHTpdMpcyY0E9h6qTdqJeQ+DxW0OKRsOV5dOVY7ULo+b5YSKXPDe8oWPJ6l2Fy8QfyPm6eZWIpNwC9VjnV5rOnx5FV8G4vT0g+YbvFiK/ifLHWx9d8eijexKpQsyAnLXCd3+sI50la9wp0Ona0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(52116014)(55112099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261026130827099003)(261026140227099003)(261022115727099003)(261026121527099003)(261026135527099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223327099003)(261021121427099003)(261021123027099003)(261021135927099003)(261021130227099003)(261009223027099003)(261021133027099003)(261009220027099003)(261009221227099003)(261009221727099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TWszSWcveFNmeS9mWVR5SmZMb3ZkcUJBUHF0c3BlOU1kNG1PbGg4WUwrS001?=
 =?utf-8?B?VzN3NVRqakpIQ3JqTFYvYnVrcnVDSEdwaDg1V3E2S0ZRWGUyaS9pY2VVYmFa?=
 =?utf-8?B?aWRRb3MzZExDS1YxYi9ncHVETTRPZFkxL09kZklTQ0p3MHRYTU5YTDdiOGpI?=
 =?utf-8?B?NWFiWWdvVGZTT1J0SjBrWldsaHBQNEZyZlZLZ1Y2Q2VFS21lS1hURzMwMEd6?=
 =?utf-8?B?aU1RVlhvdVpkZ1I4UTR4ams5SUMzRTlHMk1iaU5NTWllbDdTeTJXSDVSNUJo?=
 =?utf-8?B?ajlxeUNCamlxR045eDdISUZmYUVwQk5xSlc2NDZvSlhOaGZOU2NPSSszU1VI?=
 =?utf-8?B?R0xtL1Y4MlRreDA0TkdqQm9ERXBTdXpJQ2c1eCs3c3BERnJSaEFvbS9KVGJL?=
 =?utf-8?B?OGc2UnZ4emxqRUdjVGNNOU1hNnVEdHk1blF6WXhMMlZySC9QTEgrNEtxdkg1?=
 =?utf-8?B?ajJRT2dPb3dySEpvQm5WOXc2WnJnMGdxTW4xSGd3ZURaQzJ6Z1huOG9nayt4?=
 =?utf-8?B?YmFUTG5mRlN0REszL0FFNHZwTzVBQ08rK3F2dlpCZFVrazBNYnplRjhLVmVq?=
 =?utf-8?B?bmQ5eFd5Um9CSW44TWliRjJxaHhFdVJWWEJ4QUN2L24rK0dDSTlaOVBidFA0?=
 =?utf-8?B?bHRwQmIweVQ3WVp3WForYW5OSFJMNjJ2Q2gya1BCaXpiQ1JPODdIc2xZSitq?=
 =?utf-8?B?NUVoNlZoNHh4YXh3NWpuN1k4S0ZYUTl3d3puYmNpdHJESFRYUXNRQWptNjNw?=
 =?utf-8?B?WFhQSHFMdG5LVVFYRFFuTGpmQWRYY0N2TVJzZkMvZnhIQ1cvQTc4ZmhmVzV1?=
 =?utf-8?B?eWR2YWQ1Zzd2NlZ5eWNZT2lXZWdKdFJ2Vk5uMzRwL1JVUDVwa3FtZCsrL2hZ?=
 =?utf-8?B?ZXQ5Sk5HSGtPY3FlL3VtZlZoSERKNnJmakVzVkRzR0VwWnJPU3VEQWNOTExw?=
 =?utf-8?B?NHZSVTJieFFqWHQ5YWVGMlZKVmUrOWk2dUtHamVqOWlMT0xSL3FqMUNYRHZt?=
 =?utf-8?B?UXJWNVN3cDFTOC9yWVZpUCtTcTZGUEgvaktsSXdMQ2Z3bnV6bXhEbVVGdnFz?=
 =?utf-8?B?WFZjRHdneU1aNzdvQUhyS1hmd0MzMjNrUUVsWTVRMkFqL0V2bGpBVm1YWXBG?=
 =?utf-8?B?Z0ZDQzNFRkp6a2hqaVUvdHpuY2JTNmF2NURPdEZwMU9USWx4eVhKVVcvZ0Vn?=
 =?utf-8?B?c0JPejVZZWhaRm00ZkwxK0VObWJ6bEZ0NzhQZHpFN0YyOFo3Q3pvWWRjZGt1?=
 =?utf-8?B?L3hKbndYa0JKQVd2ay9sUzRnalA2UnJuenVZdS9rbXRyWEs3WlNqVHVCZ1h2?=
 =?utf-8?B?S1l1RmpmVy9ma2VxNEdmQ3V5ekl2bmZLNnhpNmZHQVJoQkZwM0Z5WGxIdGVL?=
 =?utf-8?B?NFhIMUN2TVRtcVF1N3JudWRmdC9DOHZrZnlGcU4xUExiYm9waXBoWGt4TXdT?=
 =?utf-8?B?a3NHUXpUZHBlUWVnYVVLbzRLRDNCREFOck0yZzFmUGN1NE10V005aVdWODRG?=
 =?utf-8?B?cFR5eHkxc3ozZCtoelNHMGFkbUZTMXlJZnNHUkkvM0MzNUN5ZVF3d3J4cGlI?=
 =?utf-8?B?THpBT09mblc1K0NaczFEZnYzdExaL2JyditoaWdXaXYzWHU2MGhSSWZzMGRB?=
 =?utf-8?B?bVl5bFBRUWNCZzFuNDJuQ1Y2STBZeWg1U2FMRnQxc292bkJwTC9nd3czQmQz?=
 =?utf-8?B?ZUtVNWxkVXlqaFBxZEJISHZvOXI2MHFobm9LNEJKWVc3V3loK2Juek8wVUxL?=
 =?utf-8?B?YzdGOHF3eTNvMWRkbHhHMEhDYTA4TGx3MWtQUGpPWkVVb2R6MkxTTDVNbkR3?=
 =?utf-8?B?dlorUzBBSElBd1FxS3hhcFlsbnZOd2ZZSUJ6M2pNWXp3V3V4SUV3Mk5rNE91?=
 =?utf-8?B?VWIzSnUvMEU4VTFiODJtTTM1Q3JPbktyR0JQaWhWRldFSG1jTk8zTDUwSUpH?=
 =?utf-8?B?bytUa2wwdE5COG9EcXJNaVRxajR1N1RqYUZORlZMVy9GL1dXSUxlMXhCREJQ?=
 =?utf-8?B?bzFQUWNWbEVGT2RzR1ErUXJIaGNST2lBejZxZTJtQzJwQVN5Q0JNSmRUOGF6?=
 =?utf-8?B?RTlhNGlvVW5MNEZYYnlTU3JKRnlqd0ZqRlhGbnZ4S0o3OW9BMXR1YzJvQ1FJ?=
 =?utf-8?B?MDFFY2JLRlNVWHZ2TjZRMVJhMCtsQWFQOVdjQUdwQ1Evb1hDbU51a1ZpTDhk?=
 =?utf-8?B?NFhMdmpzQzNKR3dBSVI2VHhIRTB6VElPb1QxU09XUVhoWjVSdjdmQm5xZDJ6?=
 =?utf-8?B?UjNQYXJXTXNaY21mRThyTG5sUE1tTEFCU1NjOG01a2psTlRobTA3bU5KMVVu?=
 =?utf-8?B?WGMxNFBaeVh3RHIrN052ZEpXUE5uMExSMFMveDM4QWNrTEpsdXUwaDZQRjk0?=
 =?utf-8?Q?dHzljQW00Kku1JC4=3D?=
X-OriginatorOrg: advantech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0dd5db8d-b5fe-48d1-382d-08df547f887c
X-MS-Exchange-CrossTenant-AuthSource: TY0PR02MB7150.apcprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:31:23.8579 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a77d40d9-dcba-4dda-b571-5f18e6da853f
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2u7TtT6p8tZGmpcmLTSqFMP4gsQX8peMoLyofYyAsN3r8OdgZNWVHQE1X4Ip2im9zJYhZ4fI52QMQ6oghH3xrR0xATFUsMrP9jcOMqCzfNY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: JH0PR02MB6777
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series implements a set of drivers allowing to support the
Advantech EIO-2xx series of devices.
This includes GPIO, hwmon, I2C bus, backlight controller, and watchdog driver.
This series of patches targets several different subsystems, but the MFD
subsystem is the main target.

Change in v3
- Rebased on v7.4
MFD
- Rename patch to match subsystem naming conventions
- Add missing ISA dependency
- Make EIO devices struct const
- Replace cast by safer call
- Correct memory request call size
- Lock port after failed chip id check
- Make eio_init more robust
- Rework acpi_init_param to return type-safe error codes
GPIO
- Rename patch to match subsystem naming conventions
- Correct MAINTAINERS file
- Use common prefix in symbols
- Fix return values
- Remove magic numbers in get_dir
- Clamp return value
- Verify first write success in dir_output
HWMON
- Change struct to const
- Merge thermal and fan drivers to Hwmon driver
I2C
- Change err messages
- Change pnp_mutex to mfd global mutex
- I2c_clear: remove or and make sure there is a r + w
- wait_write_done replace timeout with i2c_clear
- Set freq change to <=
- Several data->block[0] size check
- smb_access: I2C_SMBUS_BLOCK_PROC_CALL set type correctly
- eio_reg_set_bits + eio_reg_clear_bits use correct chan->base + reg instead of reg
- Check reads when writing to data->block[0]
- Missing I2C_SMBUS_BLOCK_PROC_CALL  in switch
- In I2C_SMBUS_BLOCK_DATA solve critical cast of data->block
- Remove 10bit address since it's not supported
- Remove msg.len check
- Change goto exit with break
- Fix smbus xfer flags
- Fix I2C_SMBUS_BLOCK_MAX  check
- Fix I2C_SMBUS_I2C_BLOCK_BROKEN memcpy
- Fix situation where EC could remain stuck in config mode
- Fix set_freq when using non-default freq
BL
- Remove module parameters
- Change BL and enable logic and POWER_ON
- Probe return
WDT
- Fix timeout and pretimeout operations
- Fix several IRQ related issues
- Fix bitwise error handling

Changes in v2:
- Rebased on v7.2
MFD
- code cleanup
- Remove timeout from sysfs
- Propagate errors
- Remove version.h
GPIO
- Code cleanup
- Move gpio_chip to probe
- Remove timeout from sysfs
HWMON
- Code cleanup
- Refactor to use hwmon register with info
- Remove tacho, same interfaces as fan
I2C
- Remove timeout from sysfs
Backlight
- Code cleanup, remove ununsed max parameter
- Remove timeout sysfs
- Use helper functions instead of direct calls
- Correct return value in bl_init
- Initializing scal ein backlight_properties
- Return correct value when no backlight is enabled
- Remove log on successful probe
Watchdog
- Remove timeout and IRQ from sysfs
- Remove unnecessary logging from set_timeout/pretimeout wdt_get_type
- Remove timeleft function
- Rewrite wdt_set_irq_io to correctly handle return codes
- Remove unneeded watchdog_init_timeout
Thermal
- Remote timeout from sysfs
Fan
- Remove timeout from sysfs
- Remove unused variable temps_mc

- Link to v1: https://lore.kernel.org/all/20251212-upstream-v1-v1-0-d50d40ec8d8a@advantech.com/

Signed-off-by: Ramiro Oliveira <ramiro.oliveira@advantech.com>
---
Ramiro Oliveira (6):
      mfd: add Advantech EIO driver
      gpio: add a driver for Advantech EIO GPIO controller
      hwmon: add Advantech EIO Hardware Monitor driver
      i2c: add Advantech EIO I2C driver
      backlight: add Advantech EIO Backlight driver
      watchdog: add Advantech EIO Watchdog driver

 MAINTAINERS                      |   11 +
 drivers/gpio/Kconfig             |    6 +
 drivers/gpio/Makefile            |    1 +
 drivers/gpio/gpio-eio.c          |  272 +++++++++
 drivers/hwmon/Kconfig            |   11 +
 drivers/hwmon/Makefile           |    1 +
 drivers/hwmon/eio-hwmon.c        | 1056 ++++++++++++++++++++++++++++++++++
 drivers/i2c/busses/Kconfig       |    6 +
 drivers/i2c/busses/Makefile      |    1 +
 drivers/i2c/busses/i2c-eio.c     | 1170 ++++++++++++++++++++++++++++++++++++++
 drivers/mfd/Kconfig              |   11 +
 drivers/mfd/Makefile             |    1 +
 drivers/mfd/eio_core.c           |  657 +++++++++++++++++++++
 drivers/video/backlight/Kconfig  |    6 +
 drivers/video/backlight/Makefile |    1 +
 drivers/video/backlight/eio_bl.c |  214 +++++++
 drivers/watchdog/Kconfig         |    7 +
 drivers/watchdog/Makefile        |    1 +
 drivers/watchdog/eio_wdt.c       |  689 ++++++++++++++++++++++
 include/linux/mfd/eio.h          |  123 ++++
 20 files changed, 4245 insertions(+)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261204-upstream-v3-6e1b902095b3

Best regards,
-- 
Ramiro Oliveira <ramiro.oliveira@advantech.com>

