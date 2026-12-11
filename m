Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D65606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSSdfZv3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B4D810EEA1;
	Fri, 11 Dec 2026 19:29:00 +0000 (UTC)
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com
 [209.85.208.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8921A10EEB2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:28:54 +0000 (UTC)
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-3b04277e6f6so12287881fa.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797017332; x=1797622132; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
 b=eSSdfZv3s9FVMH5MNrO3MbHvJ7IZoKH71VPyM4w80+9PAPyE4DoQqAAZI80ewB+uds
 XyOIJoJuBxm/K3DJghW3cvj6N7yk827vcKA+5leadv8eQFnYfUGgbJIAC5HRI33P3TNX
 ulQyTQ//L+gjLzAkEtab1qJuWJligeSm3QFT+i2Nhnp/HO0uEB3RKuStWVPi5VmexgX3
 kfGq6FhhfWgB5gd+8dysnElpkzTKIUpvXwFBoDcjqk1hDm+d6Y6u1ICUmh5pY5CEFNHc
 g5eMpmSO6m0OL1ggI1M+wJdSrD2sLu9jkrtVG4tUnhiwMUwMth+PCVYVfs6cyY5NRsj6
 1Omw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017332; x=1797622132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=htE/mxzxTvAaudy19TEL4wkhJbczZiLEq9vGhwQg5pM=;
 b=CK1HDv3QbbB7qgAcC2CnZhCZBkEiJ1x4gqu2Gc/elpBoAxhUEu24iSvk/JpPQHRUj0
 7c7skC2sSCCAtCW+//+UzU3Xi90v6nfpfXXcQnyC8MeSzp/W+DRBYfYrZJHNydvzkxs+
 HvbTHeYdVtiWK/KRua+Z+6lCC6i/2GccMG1XDYtywm5hukeebIcA1eK23Y5+YS0BgDyT
 AAQi4LdJLX5AxTUviLc1XIVQJuUJTnQNwj75cp7YoFRmKPZbHZdheS4YAoJMAmq7JWc+
 KW/QYFZ2VB4PZzFOjwhy8U7zBoi1RDSgTr+czPrWlhszBm36Q11O/UiOt6tUtAWQ0yOH
 MAZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF57BFDscqj3mCl+VwWU3oUiN7jxSHyN4Mpx6NMWHkmEHAEwQqv7Vd0DWUDxj1bzVQ8Wsyf+4WWv2U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFKN2BK63grOii1hTEM91WOXrcDn4ke8E5bVrA5ru4PTHuIVpLA
 laKRJu9t7TkTegNZLR6J/jVvROGRrc1Zd1kfXABeXk89dUD+BBfbOtlz
X-Gm-Gg: AZFdTZc+uI6aG/EOR67VP9awjQ1GizY/z+A9KuFCMNcql/jWO2WBBQ3Ppmk8FBnL94w
 Zv5vHrorfP0kB9NqW/eFcz7SjKiW9Zl1ClFCyQ2Zy96RrUYhelpzvudQHTw5YN7J+VyCLCrJ/Kx
 a8ucgP7i7DWKywzF00H2Mpyt1VcOTvC2176i73jR9S/DJz0kxRnkFaRsNaoqomYmSYvH9XSehC3
 5A7u29311tfFWJ9+G9jnOMdanET58+AUfEf9ZexljA6gpDieIz/GQYXd2ihnwQ9W/aZd9OkOTm9
 KDvmu8AgwAPhMdGzWi9aIRJqc55p8DKJmjcbyi6a9qLBhlQ6nOel0fX4P3crvqQypBecWPKstve
 Wv//SxcN5TiBhT73DxA5RwCXr6lTBfylRqPlo84TXizkT6tt6iEGnNMHkMV09GT3CThLZiqVkb/
 Sg8m8jugndDmPjeunoOIddhYxWBxk7f9tOW+s40u2oVdiSvu8DSisctYxb5akW5BWZItx5nKw4Z
 oM9Br4OJfvy+aeA/xtqfn6lsIM+1RH7C5TTjH0R2KuFtKi3JL1v5a+PJuFz9RKKmZZ+8KnciSEQ
 S2/QUuGwV4t6GhjucjYceAnLDKj4RNbqSsegqvPAe96h0FAe7FAsLwJGOXwjBkv/0GKS9NzyOz0
 V/S9SEZ5Lt77UAn5ivV4d7Ll44Rt+928H902wkrUZt0oUxk3Np7hPlhh9oO/0UClqGU+ciPRGbt
 OSWLbvRRLJsi8E4tmL3E6heOdyu1jFSeQNCWUAFbFZSnJNYSOJG4Zr
X-Received: by 2002:a2e:a54b:0:b0:3ae:6450:ba8a with SMTP id
 38308e7fff4ca-3b2ad3c5894mr7703981fa.10.1797017332023; 
 Fri, 11 Dec 2026 11:28:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b292ef0cb0sm6921521fa.33.2026.12.11.11.28.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 11:28:51 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: fix use-after-free of fastrpc_user in
 dma-buf ops
Date: Fri, 11 Dec 2026 21:28:40 +0200
Message-ID: <20261211192840.1105221-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
References: <20261130045227.4150363-1-shengchao.guo@oss.qualcomm.com>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 12:52:27PM +0800, Shawn Guo wrote:
> Taking a reference on fastrpc_user from the dma-buf would create a
> cycle, as fl->maps can hold the same dma-buf and is only released when
> fastrpc_user is freed. Instead, save the handle returned by
> dma_alloc_coherent() in the buffer and use it in the DMA API calls, so
> that the dma-buf ops no longer need fastrpc_user.

Tested on an SDM712 phone (Xiaomi Mi 9 SE), in place of the local fix
from my report in Loic's thread [1]: 7.3.7 with the v7.4 fixes, the
compute-cb rework and "misc: fastrpc: Keep compute-cb devices across
channel removal" backported, plus this patch, which applies with
offsets only.

Stopping the ADSP twice while a FastCV client waits in an invoke with
exported dma-bufs no longer oopses in fastrpc_release(), as the same
tree did without this patch. The ADSP and its fastrpc daemons come
back, and FastCV zero-copy afterwards gives the same output as the
copy path. Four CDSP user-PD runs leave MemAvailable flat (-5, 0, -6
and -5 MB), so the per-PD leak doesn't come back.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (SDM712), backport to 7.3.7

[1] https://lore.kernel.org/all/20261209215855.4142856-1-gabin278@gmail.com/

Thanks,
Andrey
