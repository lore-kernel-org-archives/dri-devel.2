Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EAB606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=StKxfA/z;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=StKxfA/z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51068113511;
	Fri, 11 Dec 2026 16:08:33 +0000 (UTC)
Received: from GVXPR05CU001.outbound.protection.outlook.com
 (mail-swedencentralazon11013070.outbound.protection.outlook.com
 [52.101.83.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66A9A113505
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 16:08:21 +0000 (UTC)
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=Vr77Sk2mTBAl80Aom4WmS/rVe8ppP1NBmioL6I5OpljOMqOXjjBWHlbGPoB7I0cZYHB6nJL8Exbw3XdOD9MUsy+oHCuWuJvGamYbie90mLuFuRFBANVvLhKPr1xP9jTzwkMwXTKVjxw4azEZR6zlMX2rzWF9AglVVcVf8wH35Y9OvSEfo6u0pc/SXfXu0I6VAVpSK6v44czTymw6ew6fYU+lzH2q21rEmQUtYBs7KmzCN8stjPDOci7ytlu5rcZp7/b6IaguRDp0M8gGKfBOMFFxgKjS8qx632xRKuX52ecYFbz5UqKkwfvFGL557z4c7dUglbGDN7ROQg6htqe06g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTfo7bhyjy1TJ+BW4glmA3AYCMfjpMEFUA8SvRVG2rU=;
 b=ebInEV9OX1m5Xret27PBXaHT6Gqnn7NwDAdpzY8j8qU43ROWJ5uqQ7p/E1529GSeXbkxX51xjhiXBOcOtiDB8Qt+bwYdXE8mtfKWBHBWYmW/IeVvmw7PlwwzF0DQDDexamXlcfJVaA/WURvge+DHqu71WlptGYZ1G0O8+e3U2X68ozlzZNHfMdmsNZXbmyM6QKD/J+gdFmYy0hRre/RpDKgMuTUK47HbgPmp8/LqwSxOcuRbqBID0vSy0nvhd2DcM2rXblrT+S2+VpCrU8Vrsx0QX7Y86wJxXOmsCV647g+b+FJ1zPYSjnoFk6oUtXHsK8TYkrqh6slvVMMr2bQY3w==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=lists.freedesktop.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTfo7bhyjy1TJ+BW4glmA3AYCMfjpMEFUA8SvRVG2rU=;
 b=StKxfA/zjQyeviYkYcwt5re2S6123YW8pAyvUWMwCHlhnJcZrFgQB4a7MC/UIpzsrwFSTdcev809QkY2zdnoobMo1huo1+9TRwgxxBpITM6+8EOUQzd6Bd8Yj/mEp6M/cDT7N22tKVv5qjE5fRNR9LqypHu39gudZ+0gaAPqKIo=
Received: from DU7PR01CA0028.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:50e::13) by AMDPR08MB11507.eurprd08.prod.outlook.com
 (2603:10a6:20b:71e::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 16:08:16 +0000
Received: from DB1PEPF000509E4.eurprd03.prod.outlook.com
 (2603:10a6:10:50e:cafe::ad) by DU7PR01CA0028.outlook.office365.com
 (2603:10a6:10:50e::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 16:08:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com;
 dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB1PEPF000509E4.mail.protection.outlook.com (10.167.242.54) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:08:16 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YQ8H8mYFgCpBh4V8YaN44gKKq8A8M/Bgr5/QB6ViN5R2ntG9d5vRRLqL8fThd8841Aep/aLkwF2exRR/spYiqqFiKTd1O5DMCE2tkix12LZP94flkZ7nNzvKdM4OtmTRVKFdz3onEm5eynbvmGP834Po1QvrJ9cdHfY4PnsRKemuiay4rH0ngkGWRY2BGG/Fli+YUokz1xnNT7LdoH1Fc0A68tE+jcpgCeGeIN4oETD9zWQp1kp17+8N0R/Ls1jKgxMjoGjKm5/G4QszN+aXdKeArGr3aOCNOh4iFPj8+2Z5jRcMA/6I3OIQqC7XCCNp/mhuWPUi3Md4H+Ojph4niA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fTfo7bhyjy1TJ+BW4glmA3AYCMfjpMEFUA8SvRVG2rU=;
 b=dSLVUr4MCaRPRSvIET1pbdjxJNLomb3M1t+if3Q1u4IPig3SlAP5KMYutWzhaQCRnKkBw6BAX0s71l8CFayqIjY/jUf5ddPKeSiuiQA1Wtr3DuBBh5HoPWcwMQ9X1Ki6lYDYUUe0a3uTrNl9779fw/XSnvHexItdRJr8ALbnuPfvSpnLi3R9HJmn/Gf9cFLIQg/jSElPkQ4pV+AQlz1rG0yrsScZnLj3gwnBqOcvw3bss2n+MzMD1DRXzkEQkB5jN3BBKAhilt9hQukbQR52PNTYjY+RjjJNxa19s0cRlmj7ekvttkBbsBkwC8sA/yn6sK/qUi0zKGsJMFm0FZOWiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fTfo7bhyjy1TJ+BW4glmA3AYCMfjpMEFUA8SvRVG2rU=;
 b=StKxfA/zjQyeviYkYcwt5re2S6123YW8pAyvUWMwCHlhnJcZrFgQB4a7MC/UIpzsrwFSTdcev809QkY2zdnoobMo1huo1+9TRwgxxBpITM6+8EOUQzd6Bd8Yj/mEp6M/cDT7N22tKVv5qjE5fRNR9LqypHu39gudZ+0gaAPqKIo=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com (2603:10a6:190:53::6)
 by DU2PR08MB10087.eurprd08.prod.outlook.com with HTTP via P2P;
 Fri, 11 Dec 2026 16:07:41 +0000
Received: from MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28]) by MMZPR08MB669593.eurprd08.prod.outlook.com
 ([fe80::f3ef:efa8:e69:8b28%7]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 16:07:41 +0000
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
Subject: [PATCH v1 11/13] drm/panthor: Add runtime arbitration assignment
 helpers
Date: Fri, 11 Dec 2026 16:06:33 +0000
Message-ID: <20261211160642.652431-12-karunika.choo@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160642.652431-1-karunika.choo@arm.com>
References: <20261211160642.652431-1-karunika.choo@arm.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0184.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:376::10) To MMZPR08MB669593.eurprd08.prod.outlook.com
 (2603:10a6:190:53::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR08MB669593:EE_|DU2PR08MB10087:EE_|DB1PEPF000509E4:EE_|AMDPR08MB11507:EE_
client-request-id: bf0b2069-ce7e-496e-9dcc-06ab6ed504a8
request-id: b27e376f-563d-48ca-f390-08df57a0e1fe
X-MS-Office365-Filtering-Correlation-Id: 37e6abf5-b70a-46fa-9097-08df57a0f714
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261009221227099003|261026140227099003|261022105027099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original: OKit9pTIi1BbJxv3Qq9Hrx7K1/xZoPcNcR3H5lV48e4UapFbYXpCjV8OFMB1DB955qD0MQUGHB5u5JPfNxLYVb9EHqMAj61zVnC8YkOtJlQrgDbYuJCMsDpZeeoZid+ZdMivAb+6h5jATrL0JP/P8X/v5sV9ci8kvqzxKrACSG8j878z+nQGRrE122kcAgL/cG3j/T6DrkvI0EQsFG2OZDHH7FtYwKFcOhij+mKJkvJHZvFmNOZe92FKDiB93yE53oFGiImqtzR5i6Db/1H0c6oDJ3XNxx9krZ7mUnLhBDLWRuTb+y3CjrurGsRuIvtRnUBbL0akxKpzWQRRsNi2sYc5J+465WUjqJ+pMuj13Rnb0laCg7LH3cl3tEQ3vnExYRadq//lUYVbX4M41UPgQ0BP8npsrVxtMotjPRO2J1yUMzk0+TbJteRU703q887ivTRFwOPkd6/Js/NKHw5zoOOz6eAkhrVSrrk4B3t1f1MJ25Blz0bZRlwGB7wJJJQW9ZvXJecC+HAfExaWOdKZbyxSsIcDHS6fS3cWL87nYjbv7s9Y+7uW874Yy0ZxTimdyTYzsZy1UqYSXVaiab1Q8Lf+7jm+TVrEfHYWoE/2uGMUTvb6ND5MU+2ZwZtSVD96+xygzs7elu7shm9TufhKWGKcpE6uIWK7NzFM2oJ+ZXY=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261009221227099003)(261026140227099003)(261022105027099003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-Exchange-RoutingPolicyChecked: SuFWnJ2lRqRlatYJECJBnAiB3wjxxxzP+djUceHm6mDErvjWSeAa7Uv6PfHchswge4qt4JU+1a3CI/EIkp2ZN2cmAeOQqmJMZ5WmTy/lWx3ItqBtpg28Q0HjHsM3tW8+YfTepYj8Vr9WMqqYNr9QJCGhj4ecOEG4CfQSAWl4MicPFC2UBKyhrPdcW7cMsJsfOCfGFip/0FI4M1Af3/0TasqNOwtzA9/56C+zm9OHQjddrIYMaMpAF0SHrSramGE3zk2QejSEsZM4lMYoDSMQ0Xgh5s1XNz1cCsK2otS5WgmGpOTEzQPHBgzICMLtpo9lDUv+0rX/pU1o7x7ZjkU0eQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR08MB10087
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: b27e376f-563d-48ca-f390-08df57a0e1fe
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|14060799003|82310400026|376014|35042699022|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|261009221227099003|6133799003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: sD25B+UIKVvD4k3uhdIdBUMzkfKYBVdDvlLi9NDFeUs5WqAmT5C+veaco8vHk7CiF1hrOqmRGeu0P+eBcRMy1IAuvyTUDY+8lNE1jxjioh5CALDPl13nHMvL0b7Ey1CdssfdmXgIrChJG1j65yAlvGBY33NxgKSR7AnW2oUp8ZY6TWm/b8LfstZ5Lsu9v0L5A1+smhoBGMIJABRyNWGHfTOLT9sKWv739D8W18CpeQFkODNBnbK9p3YGAlU//zV+CpWG6+k1IuW0ZJNnfKS+UL/zK2B9dCncddWOYSVbse/tL3cCEfCl3HRQjmKcPPpn5x9XkQPQRaHsu5HqejVBiAaMK4TrvAfRnFnoJmksNVvspQosXZR/lVRsrmnHv+BYRmYSwFtzPuRdFfKSUyEhdBsGoEUc62boBy/9NOESYf7xKKrku+XYiVqEY+nAQ7uiod9UA4RNw3dCwAizkfdaJ1+ErdPiR/+8zQcHrRAwlBsXFfp2a6qJi8Q6f9GTZ/w4N85Y5pGWnA5J8lbBSU4XbOcg02zdBL/6KTFPCAgjc2phd/nH49Sg75b6tp1ks0VLbuYsdULU2QMZNX8ibjmIzzNkHlPbUOOmK+m/ABgnMrPpnj9Kk2EXbtpoPr88jPyiOTN+FeTwcJVvMkPwhK4K1ttSzLbtC/rK43Vcb4V9qhm1Mx2IL09sayqKDvXc7lPLZGOvHkwBTCqZFNO+Ro5lbw==
X-Forefront-Antispam-Report: CIP:4.158.2.129; CTRY:GB; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:outbound-uk1.az.dlp.m.darktrace.com;
 PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(82310400026)(376014)(35042699022)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(261009221227099003)(6133799003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: UT6BvlQZR4s7FCSi9jpia8X6AkoqQui7A5hri7gbHvSgiYDU5KnjAl8BHb59o70YJ/gkKpUaKoZdF7Vk6nPnAAMGpXznRFxiCykEJxz7wkyr+Mc7yirMxfSR4Xkm9c24lI/I1glIqROC6TS2jqUbKUiBtHdLUmd6XysUeCi5w4dskpWSH+OxgDwCiqTZk4yXDq1OFa+i6CjE4c4tmNwTlO4/husuW0boXWZaOezTnP5YZrEYF1M4YQU4zPoGWxdl7mYm1xFi57oHUASufzJRVxXC+S1ABIzDARuZIUnNDcmld//UAiKIbm3d1T4tNW+F7CnAn+l4cbzB4mo1I08QW5b6Mm+vNdCIrTrI4DtOvoCyZdMGq+H9YQ5tgrNxW6e2p3M5UchRZg7oEnQCUxI8iwza0rGSbuTNaIHEI9t57yuoZpVkhUpnbwK2gfOteRbi
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:08:16.0484 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37e6abf5-b70a-46fa-9097-08df57a0f714
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d; Ip=[4.158.2.129];
 Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB1PEPF000509E4.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB11507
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

Add helpers used to change access-window and slice assignments at
runtime.

Stop the affected scheduler while configuration changes are applied,
validate ownership and resource-group constraints, remove stale queued
requests for unassigned access windows, and replay pending requests
when an access window is assigned again.

Signed-off-by: Karunika Choo <karunika.choo@arm.com>
---
 .../panthor/arbitration/panthor_arbitration.h |   8 +
 .../arbitration/panthor_arbitration_drv.c     | 269 +++++++++++++++++-
 .../arbitration/panthor_arbitration_sched.c   |  34 +++
 .../arbitration/panthor_arbitration_sched.h   |   5 +
 4 files changed, 315 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
index f32ec6691cb3..f45b51d8b56e 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration.h
@@ -9,6 +9,7 @@
 #include <linux/fwnode.h>
 #include <linux/types.h>
 #include <linux/spinlock.h>
+#include <linux/mutex.h>
 
 struct device;
 struct panthor_arbitration_sched;
@@ -48,6 +49,9 @@ struct panthor_arbitration {
 	/** @dt_info: Properties parsed from the device tree */
 	struct panthor_arbitration_dt_info dt_info;
 
+	/** @assignment_op_lock: Protects assignment operations */
+	struct mutex assignment_op_lock;
+
 	/** @assignment_lock: Protects assignments */
 	spinlock_t assignment_lock;
 
@@ -77,4 +81,8 @@ int panthor_arbitration_on_close(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_notify_yield_idle(struct panthor_arbitration *adev, u8 sched_id);
 int panthor_arbitration_notify_err(struct panthor_arbitration *adev, u8 aw_id);
 
+u32 panthor_arbitration_aw_assign_get(struct panthor_arbitration *adev, u8 pc_id);
+int panthor_arbitration_aw_assign_set(struct panthor_arbitration *adev, u8 pc_id, u32 mask);
+int panthor_arbitration_slice_assign_set(struct panthor_arbitration *adev, u8 pc_id, u8 mask);
+
 #endif
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
index 8c598825888b..fa3e5955d1ef 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_drv.c
@@ -99,6 +99,20 @@ static u32 arbitration_get_sched_aw_mask(struct panthor_arbitration *adev,
 	return aw_mask;
 }
 
+static u32 arbitration_get_assigned_aw_mask(struct panthor_arbitration *adev)
+{
+	u32 aw_mask = 0;
+
+	lockdep_assert_held(&adev->assignment_lock);
+
+	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++) {
+		if (adev->aw_sched_map[i] != -1)
+			aw_mask |= BIT(i);
+	}
+
+	return aw_mask;
+}
+
 static int arbitration_dt_parse_pc_u32_masks(struct panthor_arbitration *adev,
 					     const char *prop_name,
 					     u32 *arr_ptr, int max)
@@ -255,11 +269,24 @@ static int arbitration_sched_try_start(struct panthor_arbitration *adev, u8 sche
 	return panthor_arbitration_sched_start(sched);
 }
 
+static void arbitration_store_pending_requests(struct panthor_arbitration *adev, u32 mask)
+{
+	unsigned long aw_mask = mask;
+	u8 aw_id;
+
+	lockdep_assert_held(&adev->assignment_op_lock);
+
+	for_each_set_bit(aw_id, &aw_mask, AM_ARB_MAX_AW_COUNT)
+		set_bit(aw_id, adev->pending_aw_request_mask);
+}
+
 static void arbitration_retry_pending_requests(struct panthor_arbitration *adev, u32 mask)
 {
 	unsigned long aw_mask = mask;
 	u8 aw_id;
 
+	lockdep_assert_held(&adev->assignment_op_lock);
+
 	for_each_set_bit(aw_id, &aw_mask, AM_ARB_MAX_AW_COUNT) {
 		int ret;
 
@@ -417,11 +444,250 @@ static int arbitration_resource_init(struct panthor_arbitration *adev)
 			return ret;
 	}
 
-	arbitration_retry_pending_requests(adev, AM_ARB_MAX_AW_MASK);
+	scoped_guard(mutex, &adev->assignment_op_lock)
+		arbitration_retry_pending_requests(adev, AM_ARB_MAX_AW_MASK);
 
 	return 0;
 }
 
+static int arbitration_aw_assign_set(struct panthor_arbitration *adev, u8 pc_id, u32 mask)
+{
+	struct panthor_arbitration_sched *sched = adev->sched[pc_id];
+	u32 needs_unassign_mask;
+	u32 assigned_mask;
+	u32 current_mask;
+	u32 pending_mask;
+	u32 add_mask;
+	u32 del_mask;
+	int ret;
+
+	lockdep_assert_held(&adev->assignment_op_lock);
+
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+		assigned_mask = arbitration_get_assigned_aw_mask(adev);
+		current_mask = arbitration_get_sched_aw_mask(adev, pc_id);
+	}
+	needs_unassign_mask = (assigned_mask & mask) & ~current_mask;
+
+	if (needs_unassign_mask) {
+		dev_err(adev->dev,
+			"pc%u: AW (0x%x) must be unassigned for assignment",
+			pc_id, needs_unassign_mask);
+		return -EINVAL;
+	}
+
+	add_mask = mask & ~current_mask;
+	del_mask = current_mask & ~mask;
+
+	if (add_mask == 0 && del_mask == 0)
+		return 0;
+
+	panthor_arbitration_sched_disable_set(sched, ARB_SCHED_DISABLE_CONFIG);
+	ret = panthor_arbitration_sched_stop(sched);
+	if (ret)
+		goto out;
+
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock) {
+		for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++) {
+			if (BIT(i) & del_mask)
+				adev->aw_sched_map[i] = -1;
+
+			if (BIT(i) & add_mask)
+				adev->aw_sched_map[i] = pc_id;
+		}
+	}
+
+	/* Store pending requests for removed AWs */
+	pending_mask = panthor_arbitration_sched_remove_requests(sched, del_mask);
+	arbitration_store_pending_requests(adev, pending_mask);
+
+	/* Replay pending requests for added AWs */
+	arbitration_retry_pending_requests(adev, add_mask);
+
+out:
+	panthor_arbitration_sched_disable_clear(sched, ARB_SCHED_DISABLE_CONFIG);
+
+	return ret;
+}
+
+int panthor_arbitration_aw_assign_set(struct panthor_arbitration *adev, u8 pc_id, u32 mask)
+{
+	struct panthor_resource_group *rg;
+	u32 rg_aw_mask;
+	u32 bad_aw_mask;
+	int ret = 0;
+	int ret2;
+
+	if (pc_id >= AM_ARB_MAX_PC_COUNT || !adev->sched[pc_id] || !adev->pc[pc_id]) {
+		dev_err(adev->dev, "Invalid partition id %u", pc_id);
+		return -EINVAL;
+	}
+
+	if (mask & ~GENMASK(AM_ARB_MAX_AW_COUNT - 1, 0)) {
+		dev_err(adev->dev, "Mask (0x%x) exceeds supported AW count",
+			mask);
+		return -EINVAL;
+	}
+
+	rg = adev->rg[adev->pc_rg_map[pc_id]];
+	if (!rg) {
+		dev_err(adev->dev, "rg%u unexpectedly not initialized for pc%u",
+			adev->pc_rg_map[pc_id], pc_id);
+		return -EINVAL;
+	}
+
+	rg_aw_mask = panthor_resource_group_get_am_aw_mask(rg);
+	bad_aw_mask = mask & ~rg_aw_mask;
+	if (bad_aw_mask) {
+		dev_err(adev->dev, "AW (0x%x) not in resource group (0x%x)",
+			bad_aw_mask, rg_aw_mask);
+		return -EINVAL;
+	}
+
+	ret = pm_runtime_resume_and_get(adev->dev);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &adev->assignment_op_lock) {
+		ret = arbitration_aw_assign_set(adev, pc_id, mask);
+
+		/* Always try to start the scheduler even on failure */
+		ret2 = arbitration_sched_try_start(adev, pc_id);
+		if (!ret)
+			ret = ret2;
+	}
+
+	pm_runtime_put_autosuspend(adev->dev);
+	return ret;
+}
+
+u32 panthor_arbitration_aw_assign_get(struct panthor_arbitration *adev, u8 pc_id)
+{
+	scoped_guard(spinlock_irqsave, &adev->assignment_lock)
+		return arbitration_get_sched_aw_mask(adev, pc_id);
+}
+
+static u8 arbitration_get_slices_assigned_to_pc(struct panthor_arbitration *adev)
+{
+	u8 mask = 0;
+
+	for (int i = 0; i < AM_ARB_MAX_PC_COUNT; i++) {
+		u8 slice_mask = 0;
+
+		if (!adev->pc[i])
+			continue;
+
+		slice_mask = panthor_partition_control_get_assigned_slices(adev->pc[i]);
+
+		mask |= slice_mask;
+	}
+
+	return mask;
+}
+
+static int arbitration_slice_assign_set(struct panthor_arbitration *adev, u8 pc_id, u8 mask)
+{
+	struct panthor_arbitration_sched *sched = adev->sched[pc_id];
+	struct panthor_partition_control *pc = adev->pc[pc_id];
+	u8 needs_unassign_mask;
+	u8 assigned_mask;
+	u8 current_mask;
+	int ret;
+
+	lockdep_assert_held(&adev->assignment_op_lock);
+
+	current_mask = panthor_partition_control_get_assigned_slices(pc);
+
+	/* Same mask. No-op */
+	if (mask == current_mask)
+		return 0;
+
+	assigned_mask = arbitration_get_slices_assigned_to_pc(adev);
+	needs_unassign_mask = (mask & assigned_mask) & ~current_mask;
+	if (needs_unassign_mask) {
+		dev_err(adev->dev,
+			"pc%u: Slice (0x%x) must be unassigned for assignment",
+			pc_id, needs_unassign_mask);
+		return -EINVAL;
+	}
+
+	panthor_arbitration_sched_disable_set(sched, ARB_SCHED_DISABLE_CONFIG);
+	ret = panthor_arbitration_sched_stop(sched);
+	if (ret)
+		goto out;
+
+	ret = panthor_partition_control_deallocate_partition(pc);
+	if (ret)
+		goto out;
+
+	/* We don't have a partition, we should block any scheduling */
+	panthor_arbitration_sched_disable_set(sched, ARB_SCHED_DISABLE_RESOURCE);
+
+	if (mask)
+		ret = panthor_partition_control_create_partition(pc, mask);
+
+out:
+	panthor_arbitration_sched_disable_clear(sched, ARB_SCHED_DISABLE_CONFIG);
+
+	return ret;
+}
+
+int panthor_arbitration_slice_assign_set(struct panthor_arbitration *adev, u8 pc_id, u8 mask)
+{
+	struct panthor_resource_group *rg;
+	u32 rg_slice_mask;
+	u32 bad_slice_mask;
+	int ret;
+	int ret2;
+
+	if (pc_id >= AM_ARB_MAX_PC_COUNT || !adev->sched[pc_id] || !adev->pc[pc_id]) {
+		dev_err(adev->dev, "Invalid scheduler id %u", pc_id);
+		return -EINVAL;
+	}
+
+	if (mask & ~GENMASK(AM_ARB_MAX_SLICE_COUNT - 1, 0)) {
+		dev_err(adev->dev, "Mask (0x%x) exceeds supported slice count",
+			mask);
+		return -EINVAL;
+	}
+
+	if (mask & (mask + (mask & (0u - mask)))) {
+		dev_err(adev->dev, "Mask (0x%x) cannot be sparse", mask);
+		return -EINVAL;
+	}
+
+	rg = adev->rg[adev->pc_rg_map[pc_id]];
+	if (!rg) {
+		dev_err(adev->dev, "rg%u unexpectedly not initialized for pc%u",
+			adev->pc_rg_map[pc_id], pc_id);
+		return -EINVAL;
+	}
+
+	rg_slice_mask = panthor_resource_group_get_am_slice_mask(rg);
+	bad_slice_mask = mask & ~rg_slice_mask;
+	if (bad_slice_mask) {
+		dev_err(adev->dev, "Slice (0x%x) not in resource group (0x%x)",
+			bad_slice_mask, rg_slice_mask);
+		return -EINVAL;
+	}
+
+	ret = pm_runtime_resume_and_get(adev->dev);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &adev->assignment_op_lock) {
+		ret = arbitration_slice_assign_set(adev, pc_id, mask);
+
+		/* Always try to start the scheduler even on failure */
+		ret2 = arbitration_sched_try_start(adev, pc_id);
+		if (!ret)
+			ret = ret2;
+	}
+
+	pm_runtime_put_autosuspend(adev->dev);
+	return ret;
+}
+
 /* AW to Arbiter events */
 int panthor_arbitration_on_request(struct panthor_arbitration *adev, u8 aw_id)
 {
@@ -522,6 +788,7 @@ static int panthor_arbitration_probe(struct platform_device *pdev)
 
 	adev->dev = dev;
 
+	mutex_init(&adev->assignment_op_lock);
 	spin_lock_init(&adev->assignment_lock);
 	for (int i = 0; i < AM_ARB_MAX_AW_COUNT; i++)
 		adev->aw_sched_map[i] = -1;
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
index f137b73deaa3..8ad1de4b0d5c 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.c
@@ -178,6 +178,33 @@ static void arb_sched_queue_work(struct panthor_arbitration_sched *sched,
 	queue_work(sched->wq, &work->work);
 }
 
+static u32 arb_sched_remove_reqs_locked(struct panthor_arbitration_sched *sched,
+					u32 aw_mask)
+{
+	DECLARE_KFIFO(tmp, u8, 16);
+	u32 removed = 0;
+	u8 aw_id;
+
+	lockdep_assert_held(&sched->lock);
+
+	INIT_KFIFO(tmp);
+
+	while (kfifo_get(&sched->queue, &aw_id)) {
+		if (BIT(aw_id) & aw_mask) {
+			clear_bit(aw_id, sched->queued_mask);
+			removed |= BIT(aw_id);
+			continue;
+		}
+
+		kfifo_put(&tmp, aw_id);
+	}
+
+	while (kfifo_get(&tmp, &aw_id))
+		kfifo_put(&sched->queue, aw_id);
+
+	return removed;
+}
+
 static void arb_sched_queue_retry_work(struct panthor_arbitration_sched *sched,
 				       enum panthor_arbitration_retry_work work)
 {
@@ -880,3 +907,10 @@ void panthor_arbitration_sched_reset(struct panthor_arbitration_sched *sched, u8
 
 	arb_sched_queue_work(sched, &sched->reset_work);
 }
+
+u32 panthor_arbitration_sched_remove_requests(struct panthor_arbitration_sched *sched, u32 aw_mask)
+{
+	guard(spinlock_irqsave)(&sched->lock);
+
+	return arb_sched_remove_reqs_locked(sched, aw_mask);
+}
diff --git a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
index 7e192dfc7756..3dc09f1c8e7d 100644
--- a/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
+++ b/drivers/gpu/drm/panthor/arbitration/panthor_arbitration_sched.h
@@ -20,6 +20,9 @@ enum panthor_arb_sched_disable_reason {
 
 	/** @ARB_SCHED_DISABLE_RESOURCE: No resource assigned. scheduler disabled. */
 	ARB_SCHED_DISABLE_RESOURCE,
+
+	/** @ARB_SCHED_DISABLE_CONFIG: Resource is being reconfigured. scheduler disabled */
+	ARB_SCHED_DISABLE_CONFIG,
 };
 
 int panthor_arbitration_sched_init(struct panthor_arbitration *adev);
@@ -38,6 +41,8 @@ void panthor_arbitration_sched_disable_clear(struct panthor_arbitration_sched *s
 
 void panthor_arbitration_sched_reset(struct panthor_arbitration_sched *sched, u8 aw_id);
 
+u32 panthor_arbitration_sched_remove_requests(struct panthor_arbitration_sched *sched, u32 aw_mask);
+
 int panthor_arbitration_sched_on_request(struct panthor_arbitration_sched *sched, u8 aw_id);
 int panthor_arbitration_sched_on_idle(struct panthor_arbitration_sched *sched, u8 aw_id);
 int panthor_arbitration_sched_on_stopped(struct panthor_arbitration_sched *sched, u8 aw_id);
-- 
2.43.0

