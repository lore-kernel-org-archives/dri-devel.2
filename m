Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9E6606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gehealthcare.com header.i=@gehealthcare.com header.a=rsa-sha256 header.s=selector1 header.b=ksjgiBvu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35FA310F4B9;
	Tue, 29 Dec 2026 10:22:13 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012022.outbound.protection.outlook.com [52.101.53.22])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2F7610E4D7
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 10:07:38 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E4e5Rb2u1gANEhVcdhv3azfjVsO9uvZ8eOlIDxhTHIgiU1f/ivfGDHRcLKKIr6D2c8OP/lgICzjE6Ctfhkta9YXFaiY2gLZu8SbzWH3bmF28d64jr+w37NetFWqpOA+Mg/UNAgzJ4klIpKRn3ZqXV2G8FFSfM80pIDmhXGcFxlR4Xl+MX3nj1jqP4wUZCSC28J6ezzmCT7iT4r+6aZAAGMryzlAkTUPt4eSLnF4KgJM4mb/H6f9dNY3/APAF29DeHTBXoANk4EyeeC06VpAeK4Hu1u9VG8ZjpFe0CuM5nFIqiSHUO0tIz2SUW2qtFsrYYXw7chmMqO5y3rFbTUTK5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nQvzgStcRPkI6xGDqcz1mJdpoKt3PLJLqQ5ntDlxN4I=;
 b=bLqUGYzYQY9ikzEGTPzHsBUYUJa4EwYBpyao/Xta0cFAFby1fvsDajawLKf6CWssfSHTjYKwvFn5JGwpm+ammCVW8CBoncTPT5JMRqQrNLoVDgJFS0GxlLn2ZboQAmCv2wGZcEKUSerXMk4mwf1H8BCZD0P7mRh84+JdUIbB4Fh8lXl5EOKz1nrsPiQgXDSLo9bMqSog5RBC2rVjBuCmeohgPnWNrx4wyw7tCTTrQmrpsypBwKuxiT6qZ0E3xGMCXykE6FImxfRZgsEjwbxHoADYwJGr3W7TlWplew8HkJn0rFjZeJAoQTxzp9RdcgEnirTw/p2TQsNfELq5ZhGjYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 165.85.157.49) smtp.rcpttodomain=lists.freedesktop.org
 smtp.mailfrom=gehealthcare.com; dmarc=fail (p=quarantine sp=quarantine
 pct=100) action=quarantine header.from=gehealthcare.com; dkim=none (message
 not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gehealthcare.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nQvzgStcRPkI6xGDqcz1mJdpoKt3PLJLqQ5ntDlxN4I=;
 b=ksjgiBvu/MSP4M+peCaldyo7EHvCp/O4XYbHYAHigc0lozNM8ITsrYZghs7E9olt0W+UK7w4mgWhnQCwiYMDev4LjKr0U/mNoye4wvHW+IDFcFq4GFFEid4Lc8yu8H2Y85TdJVSITSjnFwwgXSiS14c2Vx4Jao1fgFkhQDBZqH7cFJEirEtRRpBp/TTk1Zgtz8ADRTEvCqFySkxe3ar5qqyeSVTgAgseq4dRnI7hjPuxLb00zySZ0lKvKE/f6GpcjtCxjgG5UKvRQMqVltM0JNfpDYopKFOQZTczh8qnqnUolJ2ZbJtRFHeP9Da3ClfSdQSiSy6SBeG383sOlolcYQ==
Received: from CH0PR03CA0201.namprd03.prod.outlook.com (2603:10b6:610:e4::26)
 by SAWPR22MB996770.namprd22.prod.outlook.com (2603:10b6:806:54e::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Mon, 28 Dec
 2026 10:07:36 +0000
Received: from BN1PEPF00018549.namprd05.prod.outlook.com
 (2603:10b6:610:e4:cafe::50) by CH0PR03CA0201.outlook.office365.com
 (2603:10b6:610:e4::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Mon,
 28 Dec 2026 10:07:35 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 165.85.157.49)
 smtp.mailfrom=gehealthcare.com; dkim=none (message not
 signed) header.d=none;dmarc=fail action=quarantine
 header.from=gehealthcare.com;
Received-SPF: Fail (protection.outlook.com: domain of gehealthcare.com does
 not designate 165.85.157.49 as permitted sender)
 receiver=protection.outlook.com; client-ip=165.85.157.49;
 helo=mkerelay2.compute.ge-healthcare.net;
Received: from mkerelay2.compute.ge-healthcare.net (165.85.157.49) by
 BN1PEPF00018549.mail.protection.outlook.com (10.167.248.8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Mon, 28 Dec 2026 10:07:34 +0000
Received: from zeus (zoo13.fihel.lab.ge-healthcare.net [10.168.174.111])
 by builder1.fihel.lab.ge-healthcare.net (Postfix) with SMTP id 9DF5672A8;
 Mon, 28 Dec 2026 12:07:32 +0200 (EET)
Date: Mon, 28 Dec 2026 12:07:32 +0200
From: Ian Ray <ian.ray@gehealthcare.com>
To: Bingxian Yan <yanbingxian86@gmail.com>
Cc: Peter Senna Tschudin <peter.senna@gmail.com>,
 Martyn Welch <martyn.welch@collabora.co.uk>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] MAINTAINERS: fix stale DT binding path for MEGACHIPS
 STDPXXXX-GE-B850V3-FW
Message-ID: <azI05PzSRHKTnLVe@zeus>
References: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKoTxXM5Txs6VfUSxHL8ijoGOsqdm2KsBdEBOrWvHFvBLJGseA@mail.gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018549:EE_|SAWPR22MB996770:EE_
X-MS-Office365-Filtering-Correlation-Id: d8bb6a0f-abe3-45dc-058d-08df64ca64d6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|261223233116899003|18002099003|22082099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: E3qFLpR8qYbYyHAZ62+hGvJNyhtrCZQRavkoQfqd4VA01a3qNB9LJh5KIm8DgKM06Ta1iZ5rNBh4OOs66J3pgcD6f+0KcjSwQjzIWwv68lo6rh5RmVl4OVl+crzftdRmtkVH3v1/wKvbMXsL3yKPCuLIQJilKwXFy4k7849j9QTZ7XbROjjjPjaM7+qJAM6bm/uIg3cwfzhYO0a/vQeYVkVdyD5F48/NAZjAy5YOXA6hbBVuN+FL7Auvc/pQdyyNjekcMhkWhDT30LRJekvkdqZHYPx557zZuWD0M6sngJcnoO6deAns2PHTbdtADC1/XRXX9h2M5yPttWM94WJjVinQNrpzj+1sipsU/TWExbIr7yXI9NJMM0qIqNqhqYGvBbGzo7hxmLa3CqFh45ep6lQYbeevJfcZHYwGH2iiH+0BvSQc0kdoZEpTbYKeF8Jj0VcYKji5C5AG62Kxm25MIp4/KUQrIk8IZJGeEBOGyM1cH2vqed81O2vU4iXhpWk+qRDKkI36PUsN1s92ZHPNxM4J5T+lQgoOqbiaYczqYIZ2M5DlLZjARfvT6uexjc0LNoKb20xSdHxFSuTCY3wfWM76JR6VfwW7J7Yvy2bGyDJIyNrATAacFq5DYfz+egpvP37tMz/yGGvKBsN5Cp53l6GWV07vLYNTdh5/OXi96zX76LJEncwaBKLG7C0PWi3yHAK2bzRsqW4lVOJUh15Vow==
X-Forefront-Antispam-Report: CIP:165.85.157.49; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:mkerelay2.compute.ge-healthcare.net;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: LV6EVj3zZgXarMGepL3XOoVex4w4++nm4CfF2vp6i+fwnTgcCHAoJjsdHhgAvowm2EOUoO7g0PtEMkRPkzvsJq00mkqUven/1VrxoU3uTx7tEumMQgaDuV830LH91eNSqG3bXuAZgumzy/UWrC8sUK60Vi5Jeh7vhEtVXO7vBhG53aoleEsM9Gch+5gQqLTRQXhwxC/5QCYV19GxLW9JHsmWM43KMdF/4TpQdMNOMyxrZnP7vMzJIy/zP/StBPuLGsGffWXKAo/QugsW09lnzqfuvFXbtRTHX+43GXRcH5brotIiK9YGu8Biv3JqxeCLqZzZfLdf+hM5pad7Kfo1NnEeROlX9/DUq5JYPE+w6Gl7r9+tMo/kY6fmeZdeLjhHRUyrBxrjqD38Vt6GUE76SFCt3/ZegMhBdNB80ZmbsQ3rzUGI9CnwaeTMckTT4GyA
X-OriginatorOrg: gehealthcare.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 10:07:34.6362 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d8bb6a0f-abe3-45dc-058d-08df64ca64d6
X-MS-Exchange-CrossTenant-Id: 9a309606-d6ec-4188-a28a-298812b4bbbf
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=9a309606-d6ec-4188-a28a-298812b4bbbf; Ip=[165.85.157.49];
 Helo=[mkerelay2.compute.ge-healthcare.net]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN1PEPF00018549.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR22MB996770
X-Mailman-Approved-At: Tue, 29 Dec 2026 10:20:10 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 11:01:14PM -0600, Bingxian Yan wrote:
> The binding was converted to YAML in commit 74459b0dacce ("dt-bindings:
> display: bridge: convert megachips-stdpxxxx-ge-b850v3-fw.txt to yaml"),
> but the MAINTAINERS entry still lists the removed .txt file. Update it
> to the current .yaml path.
> 
> Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>

Reviewed--by: Ian Ray <ian.ray@gehealthcare.com>

> ---
>  MAINTAINERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f5e41ccacbdb..007805c71f0a 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17439,7 +17439,7 @@ M:      Peter Senna Tschudin <peter.senna@gmail.com>
>  M:     Ian Ray <ian.ray@gehealthcare.com>
>  M:     Martyn Welch <martyn.welch@collabora.co.uk>
>  S:     Maintained
> -F:     Documentation/devicetree/bindings/display/bridge/megachips-stdpxxxx-ge-b850v3-fw.txt
> +F:     Documentation/devicetree/bindings/display/bridge/megachips,stdp2690-ge-b850v3-fw.yaml
>  F:     drivers/gpu/drm/bridge/megachips-stdpxxxx-ge-b850v3-fw.c
> 
>  MEGARAID SCSI/SAS DRIVERS
> --
> 2.56.1
