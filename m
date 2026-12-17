Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2873606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:43:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm2 header.b=W1qAKM2J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=306WL/0K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2322710E0FC;
	Thu, 17 Dec 2026 02:43:12 +0000 (UTC)
Received: from fout-a1-smtp.messagingengine.com
 (fout-a1-smtp.messagingengine.com [103.168.172.144])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FB3A10E2A1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:43:00 +0000 (UTC)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
 by mailfout.phl.internal (Postfix) with ESMTP id 41FAAEC0266
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 21:42:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
 by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 21:42:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm2; t=1797475379; x=
 1797561779; bh=ntsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=; b=W
 1qAKM2J259xCOOTjXBUPBEmrrAfvAwXTxHsxYatnKpzzFhxrX2y/eMDQT8V44ZDG
 10bcCkIkmtQ3YiIsFyraWAcEGBV69u9/iqfE+wNZXxpjYyDjo8zgV6YJy8QkICsF
 06QT14I+ArIjLMapiscTysy67q0+Lb0QSghGvuo9D0tug1z3LdBzJmZ59E5zmlzZ
 C/BANO6RFAZYzOfhv07x93YSUtgCR0YjunHA0tZDkvE9NSdNFtvWPy731OHc6nv7
 Tgi8GRdMe/MRORqbur4nIpEvzo/zSjWHcNKyuNsSJEV9YPJse4izG+22JmNddJMB
 SDhwrcseQlfg9xNoc0dUg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797475379; x=1797561779; bh=n
 tsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=; b=306WL/0Kr6rJFh/po
 TfMWNzYZvLNNoo01Pby2rLxFvCQoPlmGvgUOJfXr8QTRiDUyqAk+LZbahgNvwCX7
 ScPSqEvwz8nRmQ9BLdOwntaQP4l9uGPRxxcDkBwCPctglhzihqPmnwri6L7k4WBy
 Bc2wwcdhWNYV3BfRuSY6IGEkTK38utJPSYrDT5QJYP1vB8hq5Lq5Mgvlh3/FGaAw
 cFITu++9RDu95REVte3h5zKSH9bb+NhP40quILWMoL2dXE6bnXzAr4W/OU+6rUF5
 AeL+/zjvzzmSCPRsBi0kRCovTRZqavYYtD3OCkDfpsI651IUc4N4OwoP+TYF77KI
 p+KyA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797475379; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm2:rsa-sha256:hevk8M3Oq1seTVMp8QrIl5bGgJWsyuKP2sRT6WxhPs9ryPx
 a9yu39lU0NKTO2F93uQhBNl2Szv6U8NdjnTnIkOLYnyNNp3NU8GILaGM3t30Qven
 0EqCPWFdf009R3/Jk2zSHxeRNcJ3sorHEqFVMYhx/r8bqaC7zUgZ1DLfwiqwPPY8
 Em7N9WC6ixDyaVP7f3D5rBIUt834+tZ3Q5jC2Fn5R419KHswrZdqwGrBGsz3Dx3n
 WefN4/Qr3Vsx0jX5q8XJ2yNpqiuDf/67CxPKset4gZTHpzx0UxNrPbxnHUzz9Jw/
 NtqE/OR0tWYrvC3Z9NkevVSSSHS1Bj+AdaGV+HA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:KQHjNYNguDXczqKYGVygMAtOW3Gov4FsimhfRMbsWTc=:ntsbsZpdYYjMvCoSb0WZLfjpMcTUO2w2/LaUL8EVFrg=;
X-ME-Sender: <xms:MUwja_DjBSvIyp6k2ffAp_HJrP0scUy-bZlUfr4kRYbLAPesOrzmyg>
 <xme:MUwja-748a5MV8QHHLCI0ju16VpnO20al9Ef7ffeaVVauBDNm3QRTRbg2VH2mJPB_
 yRfPOZrbkwp7flvH_TnONKeCxW-5WnjDw2xP4CRTECNCP6gFmKvFt4>
X-ME-Received: <xmr:MUwjazEPFJKvA5M8A7D7rNFW-k6Ct52uTvTx9chDmVWlHpuKSdr4zBvpqacuTDO7Xx9KczT7KIWp0ZKlwKiYE_1uE057OE0YvJG6H2FGWQ>
X-ME-Proxy-Cause: dmFkZTFwBIBbTrXzj3xivXUhVMSdpliVCOnJFkNb6RnuTMBmCG6HowCIhuRkP/okTRtj7T
 xAizMa62nHXb6OSRqmzQ2dL9Uv0OkXU2hTMAiCZS/eUsW5WDCnn2UXqi5LJ9wEziBS+IDZ
 ZeW2PYNj6YYzaK6454jGEA54LB8PU1f4IQRrPHzBDPlqOptTNldd+a48+nbQ/A55raXgtU
 fVGaGrg0TaEavGqYQRgXpIWtPEdISTrHzm/LSZWFl4oPwNVXBac/Q4kNXBjKC5mhqv3Uql
 EHkPZkcDa6Hl2P5opLdEe7dgYKXZmn8eQ5X0TFQQ/d+Rzo9+xKsJA7K8edCLltMiMfMiQv
 WEO5zAAy4B0DL17IMBQkJVnHCpg27LIddiBXXkFV89o5m0RD/Pj/gu1XKFpguf7JS3OZwk
 szcidKRy9c1l9jrY+0JKmCRiXntnnCuCl9UNZrQR/80eOKbqfcwx1sjVUfc4VhjfZFKhLz
 ABWn7oSAv6fzm4B8zSyTd8EF4IP8Qykf0sCu1IGVr/JSzi+9HXqyqKh78UuwYzGtdnWbHG
 t8mAmdari4Mq+22yll9GUR30WArXd+Ind10TS1DHy0VFnefYscZ8srj4CMDJ0rmTJIsafI
 Mjntx7TgdvaCkJn0vNSABj971Yxx6OLzD7YBHNwxYBumBB8wtevJvDUwRtFw
X-ME-Proxy: <xmx:MUwjaxT8lPMClE6um71JZLKtaGQ25R1e-CR2dAuEA6djSAyEC1F2fA>
 <xmx:MUwja1dSBioVehDI8qbNn2VCIrTz4RkeX5hvyQ2hRc8zMGvRsM5bow>
 <xmx:MUwja_gCYZraZR0w-rALArg7nWVnRCOpdI9RnyAOxUQtdb2lNY8ckg>
 <xmx:MUwjawK2jmr13M8lojah-GgovkbrUN0ktnrYk3M5kd4ElUSxKVyn7Q>
 <xmx:M0wja6Jj0wZX2Rzrke2Jo3xLwyTiGdH0uo-m01kCqtbFqFn3cL4DiXIn>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 21:42:52 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Heiko Stuebner <heiko@sntech.de>, Oded Gabbay <ogabbay@kernel.org>,
 Joerg Roedel <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, Simon Xue <xxm@rock-chips.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a
 submit fails
Date: Thu, 17 Dec 2026 15:42:30 +1300
Message-ID: <20261217.reply-v8-12-sob-2@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217001735.3242899-13-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-13-midgy971@gmail.com>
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Midgy,

12/13 in v8 went out with you as author and my Signed-off-by first,
over the new -EAGAIN hunk I didn't write. If you rework my patch,
please either keep me as author with a bracketed note before your SoB,
or take authorship and change mine to Co-developed-by once I've seen
the code. As is, I can't sign off on that hunk.

It also doesn't fix the issue: Mesa rocket (rkt_ml.c) uses drmIoctl(),
which loops on both EINTR and EAGAIN, so mapping -ERESTARTSYS to
-EAGAIN still replays queued jobs. (My v6 wording was wrong too, since
drm_gem_lock_reservations() can return -ERESTARTSYS.) The real fix is
the two-phase submit you mentioned.

For v9, I'd just send v6's patch 12 with the commit message fixed to
note the -ERESTARTSYS replay risk, and save the two-phase rework for a
follow-up. If you keep the -EAGAIN hunk, please drop my SoB.

13/13 looks good now, thanks.

Jiaxing
