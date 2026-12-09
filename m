Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFA2606A32F
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 16:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XSAvJi6n;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=XSAvJi6n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 22B5F1121FE;
	Wed,  9 Dec 2026 16:16:50 +0000 (UTC)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11012032.outbound.protection.outlook.com [52.101.66.32])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3EAB8112436
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 16:16:36 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=kJfat0632lk74J906dauMMnllzg1UhORibQGeIqclAfsBUoNAICRa6sWE0WOfQAtb8sRqJkmnDS7COyY6UHYL3yxpEvQGtTqYYIDsZbUjdVt6mJ5zQEU+k+R89Bf99O1wQ15laMSRLMc9FmQxkO4rxM+g6iuf0pNwC0TwixspczI+m03U+tFRhM56sa05mgfTMjKJUo4W0ZoDGKzagZ2FpvUKMiETKmINOTGzyZxKAeAhd7VmzafYkSUxtN/P7ESq3zaXnmh6RgHl54zXLqqv7ic1cEPjVTxrXCOXyuqFtXxOnXfCzH5ZBERUt/qB8nQZr5S7KZcwKlUi6i9dIYnzw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TvrOkwwnhC+2fEKLFV4ZES5VHp5/SdAHaXPVrdFDTis=;
 b=RxJUQW307X8MfwfIuqahUsrVtm/Ej7AwOQ74DJlO8wizEIGIUM17rkiKR7TaBRrxTcPPPM9xlMFQqcJOQMw/EpGmBB4LNQuuKxIqfRNr5zfdU9jraA3Rx3QpQ0vvspRVFgcf/NqwdgKqdmD+Qb529NrILqFyvG15CF0LKSonhQ1Wb1j9CJXaFAaUTKY1toLVziMnRayi+85KZm3dFCdzKB4uG3D00Z14DEvuPoWXW/bv95LrEhp9P/QxUbouUMme7csm7qbnbBNsLE+kTL1C9XbV2l83bLpq+kp78J/lXh9CC2v/tjWY8u9DtY2VNG2RUPGnRlTXxLfodbYGyYIldA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TvrOkwwnhC+2fEKLFV4ZES5VHp5/SdAHaXPVrdFDTis=;
 b=XSAvJi6nohOI/OGEy569+pkC4zZeRnq7vAw65ZxQJDuhOSBpUkyzNK5QCFAOgTqePZGL9Xmgowo4sOkoaCbIkq/AJd452Iaoozj0wXFMIJnqJE6V5sXrdL3JMEYbxk4aB8INu10DeEI68KHJvyzWb5CfGBSgnA/S0Qn7NFir4PQ=
Received: from PAZP264CA0232.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:238::8)
 by BR2PR08MB999908.eurprd08.prod.outlook.com (2603:10a6:2c8:18::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 16:16:31 +0000
Received: from ZR1PEPF0000E45E.eurprd04.prod.outlook.com
 (2603:10a6:102:238:cafe::38) by PAZP264CA0232.outlook.office365.com
 (2603:10a6:102:238::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 16:16:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 ZR1PEPF0000E45E.mail.protection.outlook.com (10.167.241.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 16:16:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T8SsIIkSR0eNZ6I11IhRH2EifiUDZcQPDa3DV/p9+Ype6wbRtoxvqGp85Ttj/eEVrMo/pNaDtAsC0OFHjuBcUQ6Kp5hgChhs0VlMcmWMYVlQx6oV7hV1pNS4Cw7vxhbGHUhzijX8xTN35krt9Nl8kueYkvGogfsq4NyKWNymVn0Hsr8921OufqeK/75pmefddBMlkaqJk7krInHIXKox79uNPkLRcDR/Um5XZec15wcOgDKR1LYfT+Wg4aCT8HEboKuMk8h7bK+WU9RRA/yFqO9Hs1EBmQrmUE/bh+h6DZjfrpt2woZBYn58adCZr5jH+b/Lh3XajiEHAteCCDuBHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TvrOkwwnhC+2fEKLFV4ZES5VHp5/SdAHaXPVrdFDTis=;
 b=BYiOXNZORGaju3oGaJPd7Kb+kUVJaf8AytimnD8J8cQ7oixgpFL/887RJgQekv3Kgm7zCWB/6mOBUvnz89EXD/VH3EBUfgyI17BaAsKbdu8zu7KhapM3FlJjFf2vV7Yx603hh73C9HRiQfQSKaBSKB2k4vFxmb/5cYnEedZxfaNri/K/RFUFYBjEkGgpPb9t3YvQ3541w8If8iPrAzeB2SjQQnLkoVCaQgAkwepPMW1kyKV6yV+6lavMIpwxWO15q/8U1lj9cmz0cI/yxENb+8gkzoVpJw+IrlBEtNIrHofLGucDy9BwgIB1ewDD9i0yfh2s5CTcWCgtOwU+cY5tpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TvrOkwwnhC+2fEKLFV4ZES5VHp5/SdAHaXPVrdFDTis=;
 b=XSAvJi6nohOI/OGEy569+pkC4zZeRnq7vAw65ZxQJDuhOSBpUkyzNK5QCFAOgTqePZGL9Xmgowo4sOkoaCbIkq/AJd452Iaoozj0wXFMIJnqJE6V5sXrdL3JMEYbxk4aB8INu10DeEI68KHJvyzWb5CfGBSgnA/S0Qn7NFir4PQ=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16) by GV2PR08MB8172.eurprd08.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 16:15:51 +0000
Received: from MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2]) by MIWPR08MB568805.eurprd08.prod.outlook.com
 ([fe80::be50:76ed:509a:b9f2%4]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 16:15:50 +0000
From: Karunika Choo <karunika.choo@arm.com>
To: dri-devel@lists.freedesktop.org
Cc: nd@arm.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 linux-kernel@vger.kernel.org, Akash Goel <akash.goel@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Subject: [PATCH v3 04/17] drm/panthor: Add AM message helpers
Date: Wed,  9 Dec 2026 16:14:56 +0000
Message-ID: <20261209161518.3540772-5-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161518.3540772-1-karunika.choo@arm.com>
References: <20261209161518.3540772-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0015.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2d3::19) To MIWPR08MB568805.eurprd08.prod.outlook.com
 (2603:10a6:290:e9::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MIWPR08MB568805:EE_|GV2PR08MB8172:EE_|ZR1PEPF0000E45E:EE_|BR2PR08MB999908:EE_
client-request-id: 716804ef-2f2d-4694-b216-d145184e2415
request-id: a21c9a46-865f-4763-78c2-08df560fb12a
X-MS-Office365-Filtering-Correlation-Id: a963c320-9825-430d-723f-08df560fc889
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|5023799004|11063799006|56012099006|261009223027099003|3023799007|22082099003|18002099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|10067099003|261021121427099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info-Original: 9i6XOK7VnDI+Z/FeFRGsVTG5DPs9GCt8QI3vgCIalD81iM8i+P4S1cLM6At5LaPUihSXakLzlAXLL7KsAVKWRPOJ6RUgUE6q7E3CPWehW+10JpGICh4j/wdEOSAj27Uwdv6blwwCV/aChJkga0wl7X2s6e+a2PNvH0jNCPA/++Z5fmGgjWUjRz0RXgCrWNdg9dQekck5IvON16QE5Cdebd6daOg4Q7ZBF3FS2hlTYlgWOfAmG4iXeYMG08jJTssSvxvG1Qj6u3goD/tEoA9MT5tSf4SaOspPAK2oEWAmZk9mDcKOZA1J+mkiyWL4m/wm2LZqGD2FnsRCSxD6POpTAD6U3xghRFda5IQWeoTXgiYTrxajgQp/IxfJQd8D5YYm/AKfJSouqKLA/bHXfPyN+c8tqQuvgKCinhJtwrBcmifygxCRVJIoOqUJVUvvoJvE5UnQbCBTqT7UF4sNa34a6wiUBfGWliH2axsy2zYruQMMHnbzMGVylHKg04prWLQyw+W+1Iwax9Hwt6FzpOlcDz1RVUQbwiqbowGr5oQJQS8Tp+Pxw2PG+AsGO58GlllhmOTciQVHTm+c67JG5rGPqJdCOwWNi3RcXiDHB2Vc6YYE16RfP3o3rw98TFDC/zOg9V+s+8GMbCjz1iTG+octo/EaUBVcybUmIccX/12IGOI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(5023799004)(11063799006)(56012099006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: G9Z9m8vcT1UmefjkUM3e3aso8x9qk1/EdoJ3Q2awH+TBRa75E8dCRN/xcB9GSzCGNfVdWfe0OjFciuu0J5bsM/n7FLDAq/BaVUAJ5wCHqOYzxDkBOGvejJKYUr1mcnVNPvU1Tqsvo3R7rrVf1mTd680WnHnnBg/ByS9MnzKy9qPoDtW0HhYXCPepkAAMrJfoztI0RHACZS7U89U8zgjfWcmGrsgygfACRoqVn5ERCKjIAXS8UXd7CjLv7jBsNpgMxzu4FbkReC7cWbnwsDCJLQcEQ1/L5sGYZsPyBQuh9lG7HUKjp+ca53ActI9NlvyQvVTKdGu8Gc4yZe35j+Et8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR08MB8172
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: ZR1PEPF0000E45E.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: a21c9a46-865f-4763-78c2-08df560fb12a
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|82310400026|1800799024|35042699022|14060799003|36860700016|5023799004|11063799006|261009223027099003|261021121427099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8E1YPpVPbYjjaSOo1P1cg0AToaeI7pLJFXOO/mhyvcnfPn5razJ70pCFr6+kUSFrslXrtPHkz7bTTpyNF0TCapw3dUmKPfnoort8gyx/ZUv7kUrsOf771it/G5kqzjqeYfmNdJOqgzCIq1sKlECpntjaMexEbVs0eSuXm1K8JUY9ocHr9XVOfFk3QByHy1qYy+78RewcF/aDHVt0dvZJQwT3u8z6UjHBKgyQxDZ4AwraTk5LTxevXpz8AbCaR/SUrvoxvLHtPvfBJXiUqvh6GtOe9tbdfcOki68syKJJxIM04qGwRjhPd2sIqgQ/UhuPxL5LxjyEzyBx4OpY7Ivo6RvMvh7pbyY4WT84m+uQVkFC8e4ECmXuR6uSkeECEAvozNXpUJajntZJaiVt4PN9OmYhdZ1lnQjTbLcYHvmp1Qdu88Ee8xw5aJUV1QdRCsnC4gkBdm+01p/6/27Q616lzZmuLCLFGorY5qLb4sJcpcbhanAKwPe8bpkh3uhK9G0l9qWYo2sgvBbKafFDG3NphU3RxlgznNFYCpRLZzOORin4VmqMxW8Fuki5/x29YVFiRn/JzvIDA96YD12H255zEpeQDDs+0LFllpM4DV0T9+jQuTxU0mJ9kmPqaGNu4vO+KVDWkS5ZQ8HZAW4QpQZlBv5Ba8pnej5VAQKUySoU8yevAYZYoc+nxAJs0gZUNY6ps86Bx/ckhQ8KAUbb0WYEcw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(82310400026)(1800799024)(35042699022)(14060799003)(36860700016)(5023799004)(11063799006)(261009223027099003)(261021121427099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 1pUVIaNxWqO9bqowVedIhtUGk9enT1vNdRjpdl329qrLBr/ieUpfq5Y62D9ZmMiKfdpQJkwCbkpfJF2qzrCuk77/zzBfc29ekdPP+n0Jqnz1ckz+bh6UbqJfnHYfstlZwtp6KGNMfeP01FaMsUC3EV6pi4/Pk78pVEsEGIdZJ4j1C4SMdJweS/PyQj4RrWjKbcpaSrHKGgHuMEvPkwSUrlyjCunT7W4v03/YJ1PlGEx60WKorx+nRUePOcvETIQAxmiQ310iIhNwkmf1HzHRMgzVhVT5p/HCJO45qcpXpLwbV7RhHTc/zKlgVv7LHD6P7Cny+Ax/B6EzgUe0k9RGWJnnCGaHr9kjvv3YQuuJEnArMN5f0tyGjOvD4KiVAqbyWJBhbGAUKJ4ZpV+G8jRS0GvruRgf9YTcZ+YO4/h0LULO0AuSyLyTIzgGjB3Pr6ci
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:16:29.7180 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a963c320-9825-430d-723f-08df560fc889
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: ZR1PEPF0000E45E.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR08MB999908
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

Add a shared helper layer for the AM_MESSAGE registers used by v15 GPUs
to coordinate between access windows to enable virtualisation of the
GPU.

The helper defines message IDs, register accessors, version negotiation,
and FIFO-backed sending. Outgoing messages are serialized with a
spinlock, written in the required register order, and queued for later
retry when the hardware outgoing slot is busy.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
v2:
- Tighten protocol validation flow by separating the remote version and
  reply_version to allow local validation of protocol support.
v1:
- Raises minimum/current protocol support to v2. (v1 was for G78AE)
- Removes ARB_VM_GPU_STOP.
- Return -ENOSPC instead of -ENOMEM on full outgoing FIFO.

 drivers/gpu/drm/panthor/panthor_am_msg.h | 182 +++++++++++++++++++++++
 1 file changed, 182 insertions(+)
 create mode 100644 drivers/gpu/drm/panthor/panthor_am_msg.h

diff --git a/drivers/gpu/drm/panthor/panthor_am_msg.h b/drivers/gpu/drm/panthor/panthor_am_msg.h
new file mode 100644
index 0000000000000..bc828e254517c
--- /dev/null
+++ b/drivers/gpu/drm/panthor/panthor_am_msg.h
@@ -0,0 +1,182 @@
+/* SPDX-License-Identifier: GPL-2.0 or MIT */
+/* Copyright 2026 ARM Limited. All rights reserved. */
+
+#ifndef __PANTHOR_AM_H__
+#define __PANTHOR_AM_H__
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/cleanup.h>
+#include <linux/kfifo.h>
+#include <linux/types.h>
+
+#include "panthor_device_io.h"
+
+/* Protocol versioning */
+#define ARB_VM_PROTOCOL_V1			0x1
+#define ARB_VM_PROTOCOL_V2			0x2
+
+#define AM_MSG_MIN_SUPPORTED_VERSION		ARB_VM_PROTOCOL_V2
+#define AM_MSG_CURRENT_VERSION			ARB_VM_PROTOCOL_V2
+
+#define AM_INCOMING_MESSAGE0			0x0
+#define AM_INCOMING_MESSAGE1			0x4
+#define AM_OUTGOING_MESSAGE_STATUS		0x8
+#define AM_OUTGOING_MESSAGE0			0xc
+#define AM_OUTGOING_MESSAGE1			0x10
+
+/* Arbiter to VM message IDs */
+#define ARB_VM_INIT				0x04
+
+/* VM to Arbiter message IDs */
+#define VM_ARB_INIT				0x05
+#define VM_ARB_GPU_REQUEST			0x08
+#define VM_ARB_GPU_STOPPED			0x09
+
+#define AM_MSG_ID_MASK				GENMASK(7, 0)
+#define AM_MSG_ACK_MASK				BIT(8)
+#define AM_MSG_VERSION_MASK			GENMASK(15, 9)
+
+#define AM_MSG_ID_GET(x)			FIELD_GET(AM_MSG_ID_MASK, x)
+#define AM_MSG_ACK_GET(x)			FIELD_GET(AM_MSG_ACK_MASK, x)
+#define AM_MSG_VERSION_GET(x)			FIELD_GET(AM_MSG_VERSION_MASK, x)
+
+#define AM_MSG_INIT_MAKE(_id, _ack, _version) \
+	((_id) | FIELD_PREP(AM_MSG_ACK_MASK, _ack) | FIELD_PREP(AM_MSG_VERSION_MASK, _version))
+
+#define ARB_VM_INIT_MAKE(_ack, _version)	AM_MSG_INIT_MAKE(ARB_VM_INIT, _ack, _version)
+#define VM_ARB_INIT_MAKE(_ack, _version)	AM_MSG_INIT_MAKE(VM_ARB_INIT, _ack, _version)
+
+#define AM_MSG_DEFAULT_FIFO_SIZE		4
+
+struct panthor_am_msg {
+	/** @iomem: CPU mapping of the AM_MESSAGE registers */
+	void __iomem *iomem;
+
+	/** @lock: Lock for send_fifo and outgoing message register */
+	spinlock_t lock;
+
+	/** @send_fifo: FIFO to queue of messages to send */
+	DECLARE_KFIFO(send_fifo, u64, AM_MSG_DEFAULT_FIFO_SIZE);
+
+	/** @version: Protocol version */
+	u8 version;
+};
+
+static inline void panthor_am_msg_init(struct panthor_am_msg *msg,
+				       void __iomem *iomem)
+{
+	spin_lock_init(&msg->lock);
+	INIT_KFIFO(msg->send_fifo);
+	msg->iomem = iomem;
+	msg->version = 0;
+}
+
+static inline bool panthor_am_msg_pending(struct panthor_am_msg *msg)
+{
+	return !!gpu_read(msg->iomem, AM_OUTGOING_MESSAGE_STATUS);
+}
+
+static inline u64 panthor_am_msg_read(struct panthor_am_msg *msg)
+{
+	return gpu_read64(msg->iomem, AM_INCOMING_MESSAGE0);
+}
+
+static inline void panthor_am_msg_write(struct panthor_am_msg *msg, u64 message)
+{
+	lockdep_assert_held(&msg->lock);
+
+	/*
+	 * Registers must be written in this exact order to prevent interrupts
+	 * being raised before the complete message is written.
+	 */
+	gpu_write(msg->iomem, AM_OUTGOING_MESSAGE0, lower_32_bits(message));
+	gpu_write(msg->iomem, AM_OUTGOING_MESSAGE1, upper_32_bits(message));
+}
+
+static inline int panthor_am_msg_retry(struct panthor_am_msg *msg)
+{
+	u64 message;
+
+	guard(spinlock_irqsave)(&msg->lock);
+
+	if (kfifo_is_empty(&msg->send_fifo))
+		return 0;
+
+	if (panthor_am_msg_pending(msg))
+		return -EBUSY;
+
+	/* FIFO should never be empty at this point */
+	if (!kfifo_get(&msg->send_fifo, &message))
+		return -EINVAL;
+
+	panthor_am_msg_write(msg, message);
+
+	/* There are still messages in the FIFO, notify caller to retry again */
+	if (!kfifo_is_empty(&msg->send_fifo))
+		return -EAGAIN;
+
+	return 0;
+}
+
+static inline int panthor_am_msg_send(struct panthor_am_msg *msg, u64 message)
+{
+	guard(spinlock_irqsave)(&msg->lock);
+
+	/*
+	 * If there already is a pending message in the FIFO or the outgoing
+	 * message is still not read by the receipient, add to the FIFO.
+	 */
+	if (!kfifo_is_empty(&msg->send_fifo) || panthor_am_msg_pending(msg)) {
+		if (!kfifo_put(&msg->send_fifo, message))
+			return -ENOSPC;
+
+		/*
+		 * return -EBUSY to indicate to the caller to schedule work to
+		 * retry sending messages in the FIFO.
+		 */
+		return -EBUSY;
+	}
+
+	/* We are free to write to AM_OUTGOING_MESSAGE */
+	panthor_am_msg_write(msg, message);
+
+	return 0;
+}
+
+static inline int panthor_am_msg_version_validate(struct panthor_am_msg *msg,
+						  u8 version, bool acked,
+						  u8 *reply_version)
+{
+	guard(spinlock_irqsave)(&msg->lock);
+
+	if (reply_version == NULL)
+		return -EINVAL;
+
+	msg->version = version;
+
+	if (version < AM_MSG_MIN_SUPPORTED_VERSION) {
+		*reply_version = AM_MSG_MIN_SUPPORTED_VERSION;
+		return -EOPNOTSUPP;
+	}
+
+	if (acked && version > AM_MSG_CURRENT_VERSION) {
+		*reply_version = AM_MSG_CURRENT_VERSION;
+		return -EOPNOTSUPP;
+	}
+
+	msg->version = min(version, AM_MSG_CURRENT_VERSION);
+	*reply_version = msg->version;
+
+	return 0;
+}
+
+static inline bool panthor_am_msg_supported(struct panthor_am_msg *msg)
+{
+	guard(spinlock_irqsave)(&msg->lock);
+
+	return msg->version >= AM_MSG_MIN_SUPPORTED_VERSION &&
+	       msg->version <= AM_MSG_CURRENT_VERSION;
+}
+
+#endif
-- 
2.43.0

