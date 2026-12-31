Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747E6606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:47:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKpKGTzJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C231D10E25E;
	Thu, 31 Dec 2026 21:46:57 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F87410E25E
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 21:46:51 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-387486ad5abso15981123eec.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 13:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798753611; x=1799358411; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
 b=hKpKGTzJ+hj8VrWlybX+EbmJLplfR1NAHwF6D+PIIk5+iEuIOBtHlnW+3U/epzY8uA
 ooPYtSkk5ll+9fawrSNdNT28bgx1NmEZs5DLHH07BqL1s57Jh2qvLKhZELFGGs8f84el
 pQS2n+Shqrv/Bwh0oMCNaxTvbqzzP3SvuApci18qwpn2Yk28fZZakZA2Wkb716hlKyYg
 LfTF4kW2OVuC2086QETug9CYuQFORlQbpfiK8azEw7ohGNNTKdNZBvWHaYiPudzK/6M2
 2HE5nL2ZhypgQkMEbjvhf+W3r1VlrdYp8aOIYB+dRfuNm+REHohI9wTy4OBhRb/OCVtV
 XNZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798753611; x=1799358411;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ak6DNbhhTrK+dbsS0lOaLSpPvmmCf2Cdelt2dTygRfg=;
 b=VzJgWMijmFyXQ6TcT1+fMXNl7WB77qq13duz3Kfjvjg/r9iqn4e9zho8pQemrnx0XB
 mdRbNJlzufoRSshW+VdkZx6PEAGT4AKPoq5PvmAiDWQ3dOTRCa/QXYFj1m5T6cwmqAF2
 KP2qUQGAvTCLU1bQYdHbqV+66Lrh2JpiXTtKaMAtg4GPgv/gi4He0G5j0bcJsXdTa2L+
 5st1Lbgh9CWVgB/1rpEgg4D9R20Xor/Xm2cBYrXNTNssBcuSFw7gatKm5yN9Pm8s50DH
 XYfQF5Kzh7Q4l5L1sq/4UjUDy6i1JylIJCILfRsVA+2qbHXyiQ70BRhTqQusygy/mzbT
 uRlA==
X-Forwarded-Encrypted: i=1;
 AL+hErFmoz4m6UpYE4owUVUfqiYpLsfpRtKHB3petnaO3WHVLU5JWERax031ZCSgcLKGjmvRP60NoeFdpz4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH/g9dC5sg9uEJ2NV0HSnUbGoZawWfiUV/0YfKEElz/FH9QXrd5
 cbT6a5hG2a0OdSIQF1GbMMFeEQv1bv3uPJaFdr98T3iNZXoLUZ1juFFt
X-Gm-Gg: AZFdTZeCC2LCBVU8vY5TD+B2VysdfQB4+jbaWhL1DJHRqv6GtCsOuoMMMbxTUr/DPdO
 rEvF3ViPwVgW++oiYou97meJLvg0syXot9HzPBCPUnW6JjKsbccvwJWT5DkWr6NUrHcgHyiTft7
 6n+CHiNv/MaLoAFpqSbzcQ6FuK0wwFPDO2K7sM6Sua6MtzYOO6RRdjWnKaItxt1KfoAooYBpcCt
 wjGdqftwY3DjRb75ZkLOooISdRW27TsnXx9FXEMDx9gWIwOFUOW+vep0YS7B4R1RliGjhR56JQq
 qQROTr/o5kWlJSXmkOGx6ePBqqEKOQb2Uj0jPgusn2zAxQ5bkfL5GO7hVX31weu7FkCrW+S5dSe
 7zdv47GNMIdz7Wp0uh4BbgABWHMjYMpr9HZYzkA4SlC4saCyzpJW+5UzZANWkNfDWFgNjIUBKyj
 Ah3HsXazQoIHpdcgdtOR5WILXFpTbrfkvXEA/jKZnFDcUD948ecYhCjKWw1Z+L7//osGTZr7iyi
 lTbQd64ee095zkAC1/F0Vzrq/cblwURoMbjzIrZU6K+uYbdNllQ6fS7ZGSxNNGgb5VA91O7Euhq
 HCtrpsTSyER3dls9mCv81lJrOA6vbwZ3iks=
X-Received: by 2002:a05:7301:6448:b0:376:b957:bfb with SMTP id
 5a478bee46e88-38b277e8cacmr45612362eec.17.1798753610565; 
 Thu, 31 Dec 2026 13:46:50 -0800 (PST)
Received: from dell ([82.117.226.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d075e9350sm78443785eec.23.2026.12.31.13.46.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:46:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>,
 Kyungmin Park <kyungmin.park@samsung.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH] drm/exynos: fix G2D teardown after component master
 removal
Date: Fri,  1 Jan 2027 05:46:43 +0800
Message-ID: <20261231214643.3341823-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231202931.3226161-1-0xbeac@gmail.com>
References: <20261231202931.3226161-1-0xbeac@gmail.com>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Please drop this patch. As noted in review, moving DMA unregistration
and cmdlist/runqueue teardown breaks component rebind and introduces
ordering bugs that need a separate rework.

Sorry for the noise.

Regards,
Yuansheng
