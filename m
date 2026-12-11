Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65067606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Py+53xsl;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=Py+53xsl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA875113504;
	Fri, 11 Dec 2026 16:07:56 +0000 (UTC)
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11011018.outbound.protection.outlook.com [52.101.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71E8C1134F8
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:07:44 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=K0osRaGFbHypBrRN0bUyOdPDwp5KrWwGw7QFm/FYWOgx5JuRJsiNa7EK7r6e0bw1tfh8pXLpQhgBL8nefDcoN4Wp37dmxsUgbf1IFiK1q/HilHcA2Dz+vlyZbklVUNx0t1rgZ2IK3ci0StpmWZz9OAPpTMVBHWxzbJrm41rI5Mv7AFw/IzbT2I97Sz7CIbVl/fOt9nnZxzoXzaTlSWj+hHgjxC4XsLYhUXERDs5euCc4GQT4TlwCHXx7WzVlSs73Qw3EAt1QXkR0k8DWi2fuhz3AKEBg5NXBNCtPzMnHtPEoK64Df468yL0eEOa0rvjTyjo5FZkNnW2tkqQiTZUs2Q==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pad3rhspITcIzy8RulcRTLDkSl3VS+WK4zBZ5sJJgEg=;
 b=aXKtJ/6JZRm0fGhl0rloOgjpvV2juARgTAvGlNzZgOfyNXxJc4sPqz5yWEQY9yPKQpY9UV0TUxBq4Fb+NHKWbGOqAZpugUWkEiePmAnhVrMQ6FfQlOxDy84QFw5mH2rBpRfBAaLHweJFlEf6alISECU1rli8cVnu0Hd3JmUtEyCnHa6O4fMfet8TbuFxoOVWR0leAwbH60bGWTeKvIhAxtlDnbNXzkijx1nM985Up4jzyjSTMD9roUker+e7kNMkG5TR7VIyr8yyojOwVbcN8YGdXfCRniVnZlnCFG41hXepvHHnqOiSOjRvUlQWjftLSBeGsgZCi5pHNMO1NwRhlA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pad3rhspITcIzy8RulcRTLDkSl3VS+WK4zBZ5sJJgEg=;
 b=Py+53xsl0jM+PBzf5HhcG7VBd/mS7ZWOGDfeGZUSjEJx3Plz/y8jSXoKdDI/J1aCPWbErKe+GcZY85lOa+meq5RzsFzekdDEMqTZSAgL4U7Liqrw/ZW+63hSARBjHuGi4SQIQDObo4ikfh9kH6qCsVM/82hrXr081dSBkCL5SDg=
Received: from CPH0EPF000005EB.DNKP307.PROD.OUTLOOK.COM (2603:10a6:388::633)
 by GV2PR08MB9949.eurprd08.prod.outlook.com (2603:10a6:150:ba::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 16:07:29 +0000
Received: from CPH1EPF00000521.eurprd05.prod.outlook.com (2603:10a6:388::1e4)
 by CPH0EPF000005EB.outlook.office365.com (2603:10a6:388::633) with
 Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9
 via Frontend Transport; Fri, 11 Dec 2026 16:07:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 CPH1EPF00000521.mail.protection.outlook.com (10.167.241.132) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:07:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A8bX9IniFK/+JjweamKUvIQtqPY6/PM/dkUBqwfGMnfbVdEYnAify5+/4QH7bOYlVgyMVnL4ZzS5WB/UtkJE9brDXadhN4ErSWdHPCILFqwdU4Ij4lqbmx4ZaidbJqGQiTCc4434qSv1jc2sLlvLVEOVMZ66+dFZjpHYdiTAz22pBKhOGujZo6wVVrLC+npEotJJnhHGL9YscdkDCT87vni3gaiL5WGkWaGGwZv89JJR/W7wIwUdMI5pnH+QnZ2WHFyLSQMoQVYEbTcYhp8ATRND9BM8TT1wbb7eby16WfCvxLhhW8NXGKR2RJoZ9SMr5HixoDnFXIMw0mpHgJol0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pad3rhspITcIzy8RulcRTLDkSl3VS+WK4zBZ5sJJgEg=;
 b=n7yNUkXNy4w1zBGyrKxTdDZMEBDjcinNCw7e+CaLVcNY26U32Un2ru9XQOUHsXa5VMkeMVEKLF23zzXii1oDasXXR7wfrkdxhTYy4qz51A7uVgj4l5Rer6pF153dIWQIoFAcxvxSvwSUdylUquu5g1XgmiYUgeISjQTvWZokpX6cCoaBjzc777DaUVTdGq2bj40H8mgN8pgKW6u6PvPMsqiYO3fxXqGAKwuwI+IKQPcyKmDqPN6+6RL2yEyd5cJEfRpJ4Q15E4EpXTXWakoJA9xZ9+uMt8as0eRrLtLT8yWoiP8wPkXqFhlgNYb05OHMuNCjOocRp6Uy3G+PMfKSjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pad3rhspITcIzy8RulcRTLDkSl3VS+WK4zBZ5sJJgEg=;
 b=Py+53xsl0jM+PBzf5HhcG7VBd/mS7ZWOGDfeGZUSjEJx3Plz/y8jSXoKdDI/J1aCPWbErKe+GcZY85lOa+meq5RzsFzekdDEMqTZSAgL4U7Liqrw/ZW+63hSARBjHuGi4SQIQDObo4ikfh9kH6qCsVM/82hrXr081dSBkCL5SDg=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by DU2PR08MB10203.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:06:55 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:06:55 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org
Subject: [PATCH v1 00/13] drm/panthor: Add GPU partitioning for Mali v15-AE
Date: Fri, 11 Dec 2026 16:06:22 +0000
Message-ID: <20261211160642.652431-1-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PR3P189CA0065.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:b4::10) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|DU2PR08MB10203:EE_|CPH1EPF00000521:EE_|GV2PR08MB9949:EE_
client-request-id: 0381864c-bec6-4e6c-9632-ca66c2b667fa
request-id: 07bbc8c2-8e3a-41cc-c79d-08df57a0c6ce
X-MS-Office365-Filtering-Correlation-Id: d5464c7b-a931-41d9-2ee6-08df57a0db03
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|6133799003|11063799006|261009223027099003|18002099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info-Original: hjiSOcx5UURh1NP9P51ilO9X55h8Eeu/M26o5DI9W6PNDY0XKB+FIWen4wQ1Dp6EVEF7EZicKj7gMJ5f/ztT1QnfzJivoGh86z2uQrJhTA4RES7qo6j2cDVD6xety8guyCU4q41y/nigLsoLb664e4lH+xW3neARQD+E0FN0uBdxdKLMh2eWh3hO41gKd9QamgZeFQjyce4r12l9MNiBoCJJLHWJ1cxwr3/oTHqUdcQmUraad1d/811nzP6+fiOkWHnKA/c/tQiAgXgStfQHSXC9d3sgswTV4ltpQ6Gvc1c0Keqs0mIjgsHlV909xWQI5MJeSmZfeXhR2JtAqaDuoJ45ZAmyYmF0LQKKfRlxyGfOmfYdFtikYR1whF9IEp22d1RtHqoWBE8m9/8AmTjC80dAyCRo1uSctp4do1qizRn6ORQtkrv8Iyxcp9GYjf0uYghw04uHSYBzFWHDu4e5g0xcv5VQ+sWsiRv5OhEyJSw5iK3vH3l6jn3QpDV5Ac7DUJlP8TB30rmD6YtfHSw3spJ/FYMhUlym2JKAxCqzut8B4Axac1y/6oDHSakdlk9XkdR2g+PIDoN3O/N749mJ/5kQy9j5tNkPk+YX5sh6AGfQbYPgzNS1D/fRzMFH5qbW
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(6133799003)(11063799006)(261009223027099003)(18002099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: OfEePotELQGYzMGNNmBQDbDP7FlgCp8QrJJVmi1iyqGMPvpo2WCyV82lvH2zNbmWyJSMeTGEfkPOWoPavsNcH9w3xUUh6vydlaEoSDWdXgyLrG09Bpfylx8MHA2Be8QuV3YQG4xGJQVdFlto/anpYMwh7HTMokLIMch9EMHvyAQfRiVkJ7kAaLoGyYPdnECsnJi1B9gtjMwLIosJJGt+XQBhM0aY47T5yUONs9Y93hoqjfWS2icAfKR6tbItezCCKKLxkZ8CqCrCLUUGiISIJd6RxNn4eaDYBFXdN5QiQL7y4ULfezP9d15OLDQA6FY7+8gQb7A1r7up782UTNpnmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10203
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: CPH1EPF00000521.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 07bbc8c2-8e3a-41cc-c79d-08df57a0c6ce
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|376014|23010399003|14060799003|1800799024|82310400026|35042699022|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|10067099003|261102123227099003|261009223027099003|261026121527099003|261026140227099003|13003099007|18002099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info: 1heMn8bnAp0Fr0L8zS4KmMxlR9BKieI4FZ6abm98YmWZiIBrhEQkZcZASv23GRjV3RBq5q5MzylupW8mzYm863fnqasIzSUYKmhJLPRBFopsWfVGXAsyc6N/y4h+AzUeUlbXpRHLmu7GAtYPevHNybYjkR/jxpT/i2HHsddEQZlKN1lmiOiFNyXkDVZ8ZpYmOliRZKy2fiGwEkzK0PCj5TzwfR4hMHVeLkLcO2y3RritOl1WacSStxdSZxGnCtFl5tOTHuCFtq3IjSVE8uj4vbaVO7gjG42+LxzHKsJYmEMo7Lq/iYJvEDVEnAHynnkQe7WDIjee2L+Kaz3xsZFIS8RDI4aRQO92XurM9UPuMnAmtIlOzd8CoEZCqtDdItH6GDFFlTceW8JJNVaPfxpVAuOsI7SjhNE+zTCha9aaZirvXcGSCLvCp6nPZqk/dccdBN0fny/112PEpAfQL4SWjlnStqQxIcadtyBo6CfXXZhR8nm828R7edDPvPMqQo0E7+2Uij90IkBejsZBC///V1edyle/Y5NZZH9pK/RMkGKi6kUM4Gaguk1iWLpPFA0bkYSoHmRPL8y4Mw3QxyxCyMbT/ToSenl25PhkpOiZ7PmXv+ByE/w161249RWesumTflkxnoi0o0Eb6spKUkX7TQ==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(376014)(23010399003)(14060799003)(1800799024)(82310400026)(35042699022)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(10067099003)(261102123227099003)(261009223027099003)(261026121527099003)(261026140227099003)(13003099007)(18002099003)(11063799006)(56012099006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: xg9RCZPOREmbdDxTWKZShrcJxsz/NntdvodYl6hDv/OwJkmcAMXaRS3TKY43/zvuHe64yjxvTd9+eMdUIfUYrOUuRqJRITklggtb5wT8ev7RvSGq9V7hdSELRNG4/tJsL1PvlYwyyafTa7U839LeT6qcf6E74F1BeyX+15UfdRQ3oqur02OqRGzVMHjRU4id4LoM5sPGEXpMjHi/d6AakBvnajpsKSDb++sfhOBAQy0+jThCgVZHq0ItpWZx+M7YTtT82MLNDjj4dAclTML0HacYKO1DZ395kEUPmuDDAJ9K/m9YIi2uE5Db+FNl6RN4/SINkp/6HIYZtdKDc/EumiUmHgHlqIb1c5VSH7VMEtvwG3QLTz80ylHB/RDx07d/AQaAM41RuIea+KUl0Mp6bmz8b1NQbPYjbgFO9ONKRFT7ARFRyUsLZgjpWm9rXJ80
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:07:28.9201 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d5464c7b-a931-41d9-2ee6-08df57a0db03
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF00000521.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB9949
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds GPU partitioning support for Mali v15-AE to Panthor. It
builds on v3 of the Mali v15 virtualization series [1], which in turn
depends on the FW v2 support series.

GPU partitioning provides hardware isolation between partitions where
each partition owns a contiguous range of GPU slices. The arbiter
schedules the access windows assigned to each partition, allowing
partitions to run concurrently on their own slices.

Device tree describes which slices, partition controls and access windows
belong to each resource group, along with its AMBA and L2 settings. The
system driver programs this configuration on reset and on resume. The
arbiter reads back the resources available to each group, creates the
partitions described by DT and assigns their access windows.

Each partition exposes two writable sysfs attributes, assigned_slices
and assigned_access_windows. The arbiter can only schedule work on a
partition when it has at least one slice and one access window assigned.

The arbiter informs each VM of the maximum shader and neural accelerator
(NX) core counts a partition in its resource group can provide. Panthor
exposes those limits through the GPU info query so userspace can size
its resources for any partition to which the VM's access window may be
assigned.

base-commit: 57878a473e5652383d54698d3ee1cd8e728a7436

[1] https://lore.kernel.org/all/20261209161518.3540772-1-karunika.choo@arm.com/

Kind regards,
Karunika

Karunika Choo (13):
  drm/panthor: Add support for AM_DISCOVER registers
  drm/panthor: Add support for v15-AE to panthor-system
  dt-bindings: gpu: mali-gen5: Describe per-resource-group configuration
  drm/panthor: Configure AMBA and L2 per resource group
  drm/panthor: Add resource assignment support for v15-AE GPUs
  drm/panthor: Discover resources assigned to each resource group
  drm/panthor: Add partition creation support for v15-AE GPUs
  drm/panthor: Generalize partition mask parsing and fix AW defaults
  drm/panthor: Add default slice assignment support for v15-AE GPUs
  drm/panthor: Add Mali v15-AE hardware support
  drm/panthor: Add runtime arbitration assignment helpers
  drm/panthor: Add arbitration sysfs interface
  drm/panthor: Report max partition core counts to access windows

 .../testing/sysfs-driver-panthor-arbitration  |  64 ++-
 .../gpu/arm,mali-gen5-am-assignments.yaml     |  40 +-
 .../bindings/gpu/arm,mali-gen5-am-system.yaml |   9 -
 drivers/gpu/drm/panthor/arbitration/Makefile  |   1 +
 .../panthor/arbitration/panthor_arbitration.h |  23 +-
 .../arbitration/panthor_arbitration_drv.c     | 505 +++++++++++++++-
 .../arbitration/panthor_arbitration_sched.c   |  34 ++
 .../arbitration/panthor_arbitration_sched.h   |   5 +
 .../arbitration/panthor_arbitration_sysfs.c   | 538 ++++++++++++++++++
 .../arbitration/panthor_arbitration_sysfs.h   |  13 +
 .../arbitration/panthor_partition_control.c   | 255 ++++++++-
 .../arbitration/panthor_partition_control.h   |   6 +
 .../arbitration/panthor_resource_group.c      | 157 ++++-
 .../arbitration/panthor_resource_group.h      |  14 +
 drivers/gpu/drm/panthor/panthor_am_discover.h |  87 +++
 drivers/gpu/drm/panthor/panthor_am_msg.h      |  11 +-
 drivers/gpu/drm/panthor/panthor_aw.c          |   5 +
 drivers/gpu/drm/panthor/panthor_drv.c         |   3 +-
 drivers/gpu/drm/panthor/panthor_fw.c          |   1 +
 drivers/gpu/drm/panthor/panthor_hw.c          |   2 +
 drivers/gpu/drm/panthor/panthor_hw.h          |   7 +
 drivers/gpu/drm/panthor/system/Makefile       |   1 +
 .../gpu/drm/panthor/system/panthor_assign.c   | 147 +++++
 .../gpu/drm/panthor/system/panthor_system.h   |  78 +++
 .../drm/panthor/system/panthor_system_drv.c   | 372 ++++++++++--
 include/uapi/drm/panthor_drm.h                |  12 +
 26 files changed, 2286 insertions(+), 104 deletions(-)
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.c
 create mode 100644 drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sysfs.h
 create mode 100644 drivers/gpu/drm/panthor/panthor_am_discover.h
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_assign.c
 create mode 100644 drivers/gpu/drm/panthor/system/panthor_system.h

--
2.43.0

