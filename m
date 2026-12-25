Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74305606A321
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dbqws1Q/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 582DD10EFC9;
	Fri, 25 Dec 2026 09:33:24 +0000 (UTC)
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com
 [162.62.57.252])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9299610E231
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 01:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798163515; bh=aV3WmNnCRO32fJ1zBIlxbv5umRaEKOO7UGry13cVkic=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=dbqws1Q/rYcUiYwW5rxXyfkpdlTr/ttGkUleUhL3BO7cRTod3QPPLDeJ+SwKwVU1p
 VIKKt1uT5zxcXUKsKhuVz0Vl4XSk69MhYIRF0mZdgW02Y8SrYOBhNteiS8HbDabWuE
 nybaZjm+TxVxfJhM1QzdXX54O98GTthS8bgYJlTo=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id CEEAFC35; Fri, 25 Dec 2026 09:51:46 +0800
X-QQ-mid: xmsmtpt1798163509ty50yfx29
Message-ID: <tencent_7ECB8F67BFF66E8F16FD99B76B8CC7720507@qq.com>
X-QQ-XMAILINFO: MvivV3k42cV+S8rO6VK5oVgaaeGXP/L1h93ow62UjJXGt/sGlG1LjgXmhaBulU
 ONWAvJf0ZtCsUaMUTJyNGqhCsijdZ7+3PAZkMeg9587nj7D83C8uOXQEEpW7sdh2CFSQ+oNif/y7
 1YgS4yph8EucsiCknzU/CrS/HxI1jtgQGnah/QokLjM4QSIYpPkpmV+0Tf47pojqqj6QmAmBFnzy
 tWCyzqWuPd7dExOMphUf9bnAvFttJr5qqqYZcZcxMnhc6bIMTBuiGbPxQ9y48XzKBbyad/Inhspl
 WJVyGjLS2Mtug4dUSlTVZYUCh9Gz9KE5CXiYoRbhoE+H1WaEtEd4AzZicXvdjLbsXojPhsgVntPU
 nB9U8P/2UgwpKv72tiWTYd0O3kET/piwqJxhYRFeCdDqKrZe40RdM2dpb7U+dWfAa71qvrE03SmO
 nbNwBa/OQUc0IUJE8HyeJZgWTGGvG/PTWx/6GjJsMhZ39wUhat+nmWCRRHE0UWOPt1e/1bgAnEbJ
 nfyt+Egb/ykfM3FiMH7AOJFVG2rMZGQdQGo2DbA9+6SRkh0YYHk45pjzdy2qC5wrUBW41xsiQfF4
 ZrGzvIJ4wmdc1XTuciVu8YfaMI9URH55jFkAPSZAOF+0oeBOsnzLx9P55pjyW57/Bb77DbLIfM9c
 9qjBj3Eo2oIgiLvjaAqjxMPOyrZSPp24B4ydUhPZOODCiXVhPQlcvnF01VpLiD2RdiRfHBqrT97B
 zPtOsJbigUGUHuLPUKKuUpUhPm6IcHIYSqYGC3409a4bsyKIHR5Czx4FSMMonwiyzOzS52tZEc5P
 6qKAcPcmhVx2rUV7CpxhHbrdQIcZVZol8QD19+aAZNY7kK4NefBXCoetcNkVnkR8jb4N54aA7zVJ
 sxkkyWBjqP0sP8zA3sfPUowj0G4Kgadps1m/P8QxXOXd1WOKt8zrF0S0l+qgLjWHy+/yrl55Zo7/
 VaS/bkJwQujyvAUD2RM2PXQhiETq0YQD8YcX9OrqzbrWx8Oe/MlFM1ZeLDGAcbBLilB+RlD4ipdG
 Ttv+40iRow3N28Q9kQ8yy5XsmGmzzFMqRXO41aV/N9SgHv7el9qEUzh4bNpmEPutn9FKmadYUyAz
 1blH0UKpwEiYiUplm1mOELkaEXkG9uXevC2fEmOfb83ltfEvgUKwHXyWT8l6Kud/1I4R3h
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Zhentao Lin <173039613@qq.com>
To: krzk@kernel.org
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, linusw@kernel.org,
 brgl@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch, dmitry.baryshkov@oss.qualcomm.com,
 895761900@qq.com, dave.stevenson@raspberrypi.com,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 173039613@qq.com
Subject: Re: [PATCH 2/6] dt-bindings: gpio: waveshare,
 dsi-touch-gpio: Add Freenove panel MCU
Date: Fri, 25 Dec 2026 09:51:13 +0800
X-OQ-MSGID: <20261225015113.689-2-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261224-finicky-silent-ibex-bc2cfc@quoll>
References: <tencent_3C94F3588A3C2BB563790CEA93BC85631C0A@qq.com>
 <tencent_7A8CC8724B4BBD67F5765D0F6E7DA0B75307@qq.com>
 <20261224-finicky-silent-ibex-bc2cfc@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 11:37:31AM +0100, Krzysztof Kozlowski wrote:
> so freenove,fnk0118c is your compatible, no?

Yes. v2 uses "freenove,fnk0118c":
https://lore.kernel.org/all/tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com/

