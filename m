Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC676606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 20:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KWoYj7tc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E42010E2E0;
	Fri,  1 Jan 2027 20:31:55 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2299810E9DF
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 20:31:48 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso3630376f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 12:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798835506; x=1799440306; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
 b=KWoYj7tc3imqnksIDViqKmiVmLjlPth9VUvYMTVn2IWLuWAKKOMaXdHO9CFIhRMVYq
 zVUvNfvsp6hnGLfbxspbI4fs0yehQsc+hcFL6iHH4w8hPb+V5/hAIg7/q4G+xDKQsYyb
 2v0hyGHL0Yi8KWryI29mdpYpqv+PtEMJAYF8Gzz/oGS0n4Mh2UxtejJnnHHKgYICJ+Z8
 7kX+QCLwBMG3hfzH8IVNqIqcE8nV9RwgPeN0QpE2hakRCP53K1U/eqtmcj17RhUHlgcH
 Ypfx6uno3bEVTn325XUGlSUCPFtsBlqNzidlZv1kVr+9nloyzf/h+XCAA3946Zezp2rG
 BpLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798835506; x=1799440306;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=be6wz/kblydEqi4pyrY9V9orlx1ya50j/L1OQemfQKQ=;
 b=ElAt8kXLkOCsJZAsQAlTVe6HKbWOvexbZeOF/3VcKUQhjLZB9dQN5XD1z78GqwRpH2
 FGBR61reE5ju94MLM2V3D4Aggzs+4FqVBJ7GAcPnL8mxllewZW87eaLJe3SPGqh18bxP
 +iExf1jnT5pVRZjFpMAyFjW+AOaqjbaggb/2IGuexqqDvpTLUc08JClms+Aa1DDb2HaR
 75oM+NeYt5sC803rVxAzJKDkz1JRm+ywNm4HlAYeKxSKnzAY27ab3QSj3RUCBY5gD/Ra
 PXKlK9mWEmkc4kEKr4SWl/FuvNf02wlAo28eruhdfCT/ylXyvWYCmj9dGhb3Eldh4rxc
 uTtg==
X-Forwarded-Encrypted: i=1;
 AL+hErEmmmamVOkXj2zeFXoIaGFATa1T+dFNXBdKLtmT8D/WtdOnJPedTpvnnmaqzXQQfgwI6TWJqf1Zzqs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGz5saIwGG9siNfse5qOumtODbMrEEeNOQ7Xdce/vhIirEFlYvk
 sY/rnVA63pvAbJMabx9lKnqqzwFrQjhROGjWMH52wd+s0CJ3ywR6TDPo
X-Gm-Gg: AZFdTZfSSOpYyz5ajgjHQYIVgCi+qJ2QMgCxnj8Yymm8c7XL342ALyRP0+ZEpnMt67G
 H25613iQ4qtns0pmoGEbRhqsuedcfR9EYogsrmxkZkTwz1Gf17YcdMZiraqsclXSePGAoBkHzZO
 wKzlP5GS8qXzN50HkonRQ2HfQrPTwKIFVWTHj+DO29GixwLmkfZMy3e24aclYuvj6LibZ9IoTIS
 403+QBzVbFgae+4xxRJKmSBzWmGFwNAMAEX92T0Ns3qsoHxNzwWU1jdA57Obzu5GL1Bd1ZTgk54
 CNW5W889Yhyv92UhQjUABRYdt/UIYJ/XZopwy9bfefH92gAp493tTCX1jnvsQg+EyV1s+kclOy9
 /O/XUItOG55KNuRVLWbAcTsxNKA/Fv/x9PnW0JvTtdTIqMgJoCGHynPRxGdas0oH33qAgVvb6mD
 XJxELm/kDkGIcvY9kT1fgbbu1GaILrZWBe/5klzmmVo0vjdetyaI6C7ShJVykKtHNeWVYVPehZV
 /bBLAnhDbj7NhoRF/mSqoXKCl5jErwxhjI/dx7Z7L/KCXPL+U7rdCPWr7aQCMxO+YtQlAQvkLUJ
 NH9+WxG/NhEVj+KXyigGAIHkFtmDsemB88+hSYXmog540fwASbmsSVFcFY3RC7TwX7deDU+VOT4
 U/YuAQhrIMySERXVsguPLFZpE3mBEw1VXO58/m+qwKO9YMdGmrD5luEvHiQq4JvdRPyqRSCCf9J
 2u2M/oy646530XCQvr
X-Received: by 2002:a05:6000:184b:b0:4ef:df90:e8a0 with SMTP id
 ffacd0b85a97d-4f00dee902emr48531180f8f.26.1798835506401; 
 Fri, 01 Jan 2027 12:31:46 -0800 (PST)
Received: from rumirand-microsoft-surfacepro.lan
 (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe04844c1sm75876479f8f.6.2027.01.01.12.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 12:31:46 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?=
 <ramonjesusmiranda@gmail.com>
To: tyler.baker@oss.qualcomm.com,
	srini@kernel.org
Cc: ekansh.gupta@oss.qualcomm.com, shengchao.guo@oss.qualcomm.com,
 dmitry.baryshkov@oss.qualcomm.com, arnd@arndb.de,
 gregkh@linuxfoundation.org, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
Subject: Re: [PATCH] misc: fastrpc: do not use the DMA API after the channel
 is removed
Date: Fri,  1 Jan 2027 21:31:30 +0100
Message-ID: <20270101203130.632944-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179880782715.805945.1762672129112989336@oss.qualcomm.com>
References: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
 <179880782715.805945.1762672129112989336@oss.qualcomm.com>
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

On Fri, Jan 01, 2027 at 07:50:27AM -0500, Tyler Baker wrote:
> I tried this on a Maili MTP. Crashing the CDSP while fastrpc still holds
> buffers used to oops in fastrpc_buf_free every time, and with your patch
> the kernel survives it.

Thank you for testing it, Tyler.

Shawn had already posted a series that fixes the same problem:

  https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/

I think it is the better fix. It keeps the compute-cb devices, so buffers
and maps can still be released properly after the channel is removed. My
patch leaks the buffers, skips the unmap, and still passes the removed
device to dma_buf_detach(), as the Sashiko review points out.

Srinivas, please ignore my patch and take Shawn's series instead. I have
not tested that series on my Surface Pro 11.

I checked the review comments with the help of an AI assistant (Claude).
