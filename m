Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B774606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gGD60D6s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EBAF711255C;
	Wed, 16 Dec 2026 08:34:43 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6706210FE27
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:33 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c559930c761so98135866b.2
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 03:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335912; x=1797940712;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
 b=gGD60D6srqB4C+ikcZcb75s2s1htXuIB/oeN5SqQZNpDeybKBSJc0m5Fs31mfWbQi9
 o/dqPRdgkVHxVYwyxDE2StUtrWhYPKdjxJlbauC+s6pLvfoaMkxTMtcbBlgZy/YEkKvp
 w5jVFuWC+Prp6tQ5W0WdeblehnUWRxSYEG2l1Up6CJww50JjsHDhbTGfL1lZqsQBlARq
 kjYaKHNVoTqfpEtxoMhGtqMGYq2NeZsIJSGwUF6GlzDzVSIBrRXb8FzWePLxhNzMB/0g
 2RV+//3IawjB3DQwBOgx6lAuSyR9zyI3O2WdIk3Yr+6Ob/56OpkWTaYfeyQhqS2mPX93
 94dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797335912; x=1797940712;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
 b=i1PGMblsonv3+qIvkoMMx2Ckld9EsWvvvj6g4gBjKhH5MRrn1cU1Z+vx2PtCipZUIC
 3VnOyL94gQJeGEJm/QCLzAL/ikG7eK8DBbYWz6eNZzk4S9i+1436JnvRH3GYkNmxXciX
 8nYCvnbfhof8OV5G1xVsopHCJSF0Q1W//P7SdQO2+edXycbmBcp922lg8IAyvlpngtON
 nwOIyY/qhUgzfzaCVKKTIIIHhV3bgDI+8+axNlnoZiy+3FaJ5xtEPQMJTOKJLWWhcUWj
 K5GSL4cN6iWcOb52Gao6729jpHzhPlcv2ZSWmS5Hd4P1/CEfjGIkqzxt51A9ER2N7/kl
 xPUQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF3SSrY25v/78kPpouCpn5nH3USFempVoFTJ/5in9CQkdU0t71d4AFaue9W1WAn/pSKg1VUqXJQygg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/y3h0in7xKLkV1MyTu7EvUkQ6Xwl5xULCHldVfRejyZCuyxBq+
 0W8rEf8wvG46JPrKtb/KCdkJ7IbD9I6EGW7Lo9lcf2o5bZ5KZh3Jh4C6Yy/XDucpZ8cVUNmzGJX
 cDhuT3h7kKQ==
X-Gm-Gg: AZFdTZcgJ6DeFey8v7M3AtePHGwR0gofq7ciDBCJVgcRpVZlG58EHShdlBG+4Loeo00
 h/njPt0m9IOa3e/fEy+MwbUWVKuaUDHTeEHFOXFculNY+FDyZ167Zto1OB6ostKS8wgNxgItG+A
 VbhPs1ffanq10W+Uxb0OXUeaDKnzQjPDlOBuB+AmV1hBmkWvMTL58kaa5KEwgse/M8zGRjVV/gw
 Z/IE8jq64W0kngj/g5SDg+PLFI7oK+9vkoAdtHwx0j5x6M4Pndt2vaN6s19ce6/WJu2ODz2Et4G
 /69Z4s8S0lkMoghpq2dKGFXOtvwV0mqrJJzIw+ia3bAEp9pbwfIlZHGBfpi54fEXPGYHkh075m0
 nz/kxk6Ce+hpRc7AqSg7QJJP+Tz1WPwq+9ySSC7uBG36IV0N1EBzs0hflSqAN8EcjEJrSDE+NV/
 RB0N5WPCeZnDriryMUuu0rgPaHfz13InlsdnZ1fE5Km19lqNt9Jq6s8ozbOvENzesH9YemibQcQ
 Mh4/8K+lCJpY5OnjexG35WV05YlrbxpyD7FLbqbnDZeLrY3xVgxV84T56M28aW9UvIxTEg/WpmJ
 PzukhmDQZF2Rlb74
X-Received: by 2002:a17:907:940a:b0:c55:92a2:9136 with SMTP id
 a640c23a62f3a-c55f398184dmr544526266b.37.1797335911103; 
 Tue, 15 Dec 2026 03:58:31 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:58:30 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, lumag@kernel.org,
 jonathan@marek.ca, freedreno@lists.freedesktop.org,
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Tue, 15 Dec 2026 14:58:25 +0300
Message-ID: <20261215115827.1302369-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:34:36 +0000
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

Changes in v2:
- Reword the DTS commit message to lead with the PHY revision.
- Move both AI disclosures below the commit message separators.
- No changes to either diff.

Link to v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

base-commit: 457855803966543b2fa0d6407e87df50820ec572
