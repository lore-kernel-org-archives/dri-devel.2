Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57328606A32D
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 13:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfDhooXB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B64801128C2;
	Thu,  3 Dec 2026 13:38:23 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 43D091128C2
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 13:38:17 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so118534865e9.1
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 05:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
 b=nfDhooXB6JbTK8qs0MD0F6zSgKco3CE9EgieaHGAMcvR3kTBhLf5A+AVbU8gEz5wqK
 irEbB0iB3ZRVoGs+Ut+8OoneWl2Tq4QgQIB6qY3Ko/ysCj4sDDtJdaxsPrT9qlUCdnhy
 BdTR0PjAj6ptuUni0fpxuqVKuWbf/yABYmnR19Z1rp0d4003sdsVRLymJckI91l/jE+u
 j81jhLx61k+CywjloHfavNZYV84uUlFBLxbzy3nx50+VdmUZNj7ig0RPb741s9Dz2c0o
 isxblGP3D2esnmuVtwZaYG+/ugTgkQOurW+yAHfewpl45zENRojYKIy54hc/xPJ6fG5e
 UeTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796305095; x=1796909895;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
 b=xwRlmhlWV4BQ0d9OCOyvxageAIgOcEKOEqn5l0q8u4uRCYbaEQJ1BLD2oGXGHd0uYA
 Ao0qIBFCKm4VM6mde6Wv5D3+bYX1UNpyZ4wt+YAlDiPNk3j3HtCDS4H4nkaI8eq0i2LW
 /qVLyQr3tdqVAS5CAqwF64gxu7+TqIjOIJaaOdJepYwNP+tW3SWqlsi4TqABkSZ/j2RG
 TB3jm+kn/7A1NPphVvcQXG1YXBJ2CtIjXmnybNVD1cmsRCJxpT2Lh+II6o/OlM8F1mem
 L8LHMf4vklXK3J5DRwadXL+HFFRuv6a5fa3Cp2su0W1c4aTzrbvCHgLBY6SCxfiiNctH
 nfIA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLX5ADc65kL7IkXxIWet7hTRY/WqtmtIYOsk2lPj+wSxBxB3ds83nYxTU4V2P9FsiTW8lbtJ1BoAw=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z828JHTauEibSmjYGDa6YAobyZM6eX0101VGED6fkgIld3IhHlZ
 2k/maQBtbk1SFyMlsBVjkROLdLWeCu8qXtq/n9fMon4NnLSHgk0G6wCi
X-Gm-Gg: AZFdTZd5bExnfsH+zwG3fBezIidEo1vDb4oYme4ISp8g7tah7+4O/2yh5Oa62HhHTkq
 SBMGxyDeHEWcRaXTs7AsTqeLRwCl48NU5vOyx9TqeSE6Z0d196lyHFKtiVIYebpuSNHZk0cZzvK
 FJDjtJqbsbstoFcZgaXl3OgYSTZqhYPoUdj8hJuo8PuoNVWH1qo+SBBG5LgdGFWZCrp95thWThQ
 sAK1JG8g4qlV8GLi1h/M0Pv2maQoWE/swLKio+huAGQbk6c0zjJaYyZWmvFnRcA4ySIMymCv7Vi
 D3JXTAQnE783PRH7A8JMgit2P9EmNKIRTnBOmZWSGAtpZoRdq6EVXe2g/qSVT8NGvh6+9oEM5gV
 Lag2i1nXzCXHzTRVY+pXakPJEpFZcltFjepJKPZoOoDAuVLnhWYVhAwaKvPCH4dE/sh/VJO0zjo
 VK3ugmIQ2kCnBWEykIQOzU/3Hh9tx+TlVRYJmD6Fswq2fsAjOs35f0A4G9IrpSLy97R33hHaftW
 HA42F2WZ5gH4XsAMdkRPsZGIEqrWhfvNou1CnHg6pjCTJNI74A1/alItnn5chFxDRXIptrYjR35
 W0OP9bf0X5ocTiuCCT2yH49ZE1YrKE32c94DUjYabrDZ6VYsTO0A1+/COrGoX8MlvADvHncCMjW
 XZSPVBpf8L65zLniroQLQJ7s=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id
 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318; 
 Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu.
 [89.148.88.41]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm)
 support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
