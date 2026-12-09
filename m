Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA9B606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=UVt6HbtK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D7C310E221;
	Wed,  9 Dec 2026 09:23:28 +0000 (UTC)
Received: from MRWPR03CU001.outbound.protection.outlook.com
 (mail-francesouthazon11011041.outbound.protection.outlook.com
 [40.107.130.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2250F10E221
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 09:23:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t4T9eC4kOHvKBJ/uQVs/XLiqXQX6uCZUAGzXg9AekIVh1ETB8wZRLbDUVMsPlBEBEkMKQM83Luksf40iARse9n2CAq5OGfryjuXmis9+or9NTWUiVIaDtbbY/f5XtEP5Od2BJp+mJHuEZn1rBtvh6nboi2VQIKMe9ox/GOMPyAKqEdqh0sOjxQLUpkJctXKXQMdIE299bXK/ZcatnZaYBuOZwmuKVb0SvNQ/Sbe6FmiDa6qaZkGOhBIUJbVHMlTES4RPrZjiJpUeIK3uA3RRfZTGbd9BkdCe8BzYL+k5q9g2TCrTy95yADNzXmXxs1FI/rSyFwCDJ0YVDFMGLjm9Mw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=289SN2lXO4ge2UO88HZhR062EduKtRyvp1nPR9Bkoxs=;
 b=FPUhM0TNnqI0UmnOv+K1jjhC18fsGKucO9ukA1i2fUOXAKzZFcCyaL3X7BN4JOinWsrUMFPi//VNAZxidUxRdKevElUOGPdN31hUmKpJdnynQggYBUKZGgUSEsQQxH7XEtB0wQZNPiJYH8ULLaunhs8ZMukKlMzhgauT/9jVwo/31zZKrSB2HzmIYia872o+Kcd7DIqvA6aW5ZHpuluL/O2I1TiHu4Lihn6qIJx9MlhqGqSeUwjtTTOUn6un59B88NroAC+MwkV5A1/OURHEkqG427lzJmiq6980nlXu+PuIOB01e1HWhEeimImIWRPnk2uZB8AG4rmqchrUL8H1GQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=163.com smtp.mailfrom=foss.st.com; dmarc=fail
 (p=none sp=none pct=100) action=none header.from=foss.st.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=289SN2lXO4ge2UO88HZhR062EduKtRyvp1nPR9Bkoxs=;
 b=UVt6HbtKbD4PMn0jn77NnHLqCbFSUi/f2r+Fxvr13kJ8AYTei9iDtd/Vxpj8A9ns9avhGXvNH9xpiRbq2BTTFVnxC6DapyY0ozwC8g9sLz5DYMHQJe5m8mCqhc9zNg/TC3IscVtmboPE+OB8oksD5wYHpL/AtPT3OFXFa52OiHOtDk7YBypKrVz9GrZWaKUiaylTu6TaC3BAqjgkV1kceUabjQeMEVhS8dRxUa1eQrymJgW7b6h80+2Jf9nTyC+jHA5VAO5pgNtAq1IuZoqDAWXQV1ca7OWtwXTUvGKiZgRljbWev0Vyb8P+4XtzZW7sn3zmm9oqRc7lH93btMVqEQ==
Received: from AS9PR06CA0482.eurprd06.prod.outlook.com (2603:10a6:20b:49b::7)
 by AM7PR10MB3826.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:171::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 09:23:17 +0000
Received: from CPH1EPF0000051F.eurprd04.prod.outlook.com
 (2603:10a6:20b:49b:cafe::3) by AS9PR06CA0482.outlook.office365.com
 (2603:10a6:20b:49b::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 09:23:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 CPH1EPF0000051F.mail.protection.outlook.com (10.167.241.234) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 09:23:17 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 10:24:25 +0100
Received: from localhost (10.252.26.219) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 10:23:14 +0100
From: =?UTF-8?q?Rapha=C3=ABl=20Gallais-Pou?= <raphael.gallais-pou@foss.st.com>
To: <yannick.fertre@foss.st.com>, Pengpeng Hou <hppiscas@163.com>
CC: <philippe.cornu@foss.st.com>, <maarten.lankhorst@linux.intel.com>,
 <mripard@kernel.org>, <tzimmermann@suse.de>, <airlied@gmail.com>,
 <simona@ffwll.ch>, <mcoquelin.stm32@gmail.com>,
 <alexandre.torgue@foss.st.com>, <dri-devel@lists.freedesktop.org>,
 <linux-stm32@st-md-mailman.stormreply.com>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] drm/stm: select REGMAP_MMIO
Date: Wed, 9 Dec 2026 10:23:11 +0100
Message-ID: <179680812186.263101.2737881177386588290.b4-ty@foss.st.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130130601.79220-1-hppiscas@163.com>
References: <20261130130601.79220-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CPH1EPF0000051F:EE_|AM7PR10MB3826:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fc5b314-86e7-42ca-1fc2-08df55d60f2e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|23010399003|7416014|1800799024|376014|36860700016|11063799006|22082099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|10067099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: ddW9WMfNsbrkX8d7PCsc/PAyH6wjRzwIdZU0f/WWwYNN/TS3vu2/GZxikcBcU1x3du7nJw+6GvQITMq/Iuo6ac+4JNr4pMc3i2PlN2+L9MtzQFVAQT5JmS5wyzjQrrfBPrBFccmgM2WhW35iM3Jy8vBwo8CFgZMkTX89MlDA5dUBQqcWMTvStdDaO5SBzIrFgR1IVT/58n/qDp+2N5HKbuCvZQkLrIV29Yh5I6kaCZVGo8E4wZ7oAY88611sd7KjG1C2upa3xmOauNaZTJbF9RsEkdNz9WnggOMY0YNGneqELKzsa+op4hY+n4vXLN6CGVhk6Yawruxyx8HodGwR5igcjaJ6blHXZY0/dOegiRqxThIidWw3DeySXGPqBgbQMJr91IznTEl0TaH/Sycxvcv4EIlYpiUZnLz1srVKzp3ABQHUNOtdUew0lfnmIG9ysvUJq/wrwUNaOowdq/myCR9Q49JfLNGU7Al3DP4TSxDkBg7wJHeKzu2qBlzNYptOizbfs7Gbk6uMjN433jUI+cU7cAmti0e1Gd83xVjcSIlJwab+js91c53Fg/jbvIMOkjhNV1bHBSGPCRkhrEJpVfQKFEoBFyL5pyqN8rBvGDjpSvD2xnpM2dZuSDdpob3XqQrGZlYyzpI73UlQ3lslB2UCORKTPshdP12PzrZ5Bk7j9u/t31wXzZ6NBnogNrbSj7z3Tw+P/niGKOiCu3ADKA==
X-Forefront-Antispam-Report: CIP:164.130.1.59; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(82310400026)(23010399003)(7416014)(1800799024)(376014)(36860700016)(11063799006)(22082099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 2SVzsMPs70xSdUraYC8lLQXa6Rb9KOQxKwRJw7/w1rXBjdEVD0f0FjN3yeAJv5KS3WWyRpU+cq/JqdFMxscJZfAa9XReNF/YVgZFP6XTm3pVOCvFlg80Y3VH5eTy8CqH49LDfdpRoQ0InnKj6kUkdtcamOR5QrkT3UBk0WELdiaGXPih/8dsJfItnFQNKlqqr3VHPFxyrShRmUtEpZ79RWCW2JuAySd81yVG3s/KNW4CpmZC7S9RbPGUQu3l0XLEowfLdUb8g/X4831+c0yLyBX15gGMTlR3/P+Ed+NYa8T9Uk8qG/6KNsmLGFuX3zB74uR3Iw+BLZ40CKUR4CYEOBwYG1SV3f//xGGaH5PKKM5kFhHTN/461H9hrGrakb/Kd3sdxIcBE2YIfTbp1X3MIaZDN6rsHt3HPgrPObx4C0MQn9y1Ne3RC3b0cr5uex1M
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:23:17.4982 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fc5b314-86e7-42ca-1fc2-08df55d60f2e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.59];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: CPH1EPF0000051F.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR10MB3826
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 21:06:01 +0800, Pengpeng Hou wrote:
> ltdc.c initializes an MMIO regmap using devm_regmap_init_mmio(), but
> DRM_STM does not select REGMAP_MMIO. The driver can therefore be
> enabled without the required register-transport implementation and
> fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> [...]

Applied, thanks!

[1/1] drm/stm: select REGMAP_MMIO
      commit: 35501a67cc2390291ecff8f0e5cfbbd9010720a8

Best regards,
-- 
Raphaël Gallais-Pou <raphael.gallais-pou@foss.st.com>
