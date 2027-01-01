Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1223606A683
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 00:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dNnSTta1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E56610E699;
	Fri,  1 Jan 2027 00:18:55 +0000 (UTC)
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com
 [209.85.218.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F55D10E913
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:18:48 +0000 (UTC)
Received: by mail-ej1-f49.google.com with SMTP id
 a640c23a62f3a-c4d28f75d62so1049981866b.0
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:18:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762727; cv=none;
 d=google.com; s=arc-20260327;
 b=R8eS9/mFeVfWt2aViqPxCRlBRZmi3fHOKfdOa8EeZ5fUvx9slcL/+4hFi1zxy7oPtT
 IW+VfNT+I7vpe+EzxBrdJTVKgz5oBDzqyiMdxaj/uOSKH36bIYFc+5mB/EAkJHl5mmN/
 Nfg4AluCiwSP0XZuGG+DvuqMDBvpjGaRrA991mE3fOr6VgUvx9lfejaNMclxhicWY1ps
 4i/RgysZw1qRVMGhfc0loS1AaBLmkbLwTAIvnQpEsF+wpiIanzDNhUDafXDvtxdkphFu
 kD9fiyqJ5ByA3MpFMpGDbJW+G07Dy+9ufGwQFoCHlqaATPzTTwo87MGtKZVBmzcClIk3
 ef6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
 fh=bN3WHTlzXcVIr2RkgMpk3NXK/DwXOefqRaFpMbeYf7s=;
 b=O9xi11oP33yWqwdLiCmqGBLwxFKVIvGVv/Ov4sRH/PG9W9krwiBMPc9RfUMZp1hIbz
 bLo+xrhPrlNkTuX0jwmoH14LVjxxEEL4Df1b3u8w6xYj4VsxtjJ7FXwbErR+wMaIJ+CU
 kBCrSUUuhkB8VOQIa7SNCV7fxMMQuCYdrueNvhBrd0iszV0XkI5V24vBuijXMPfs5a0a
 eDXXTnAcGKf3PGfABJ8fbKJeEGsrPqa5lDbwxGEsrXGv+RIrG1aKpr3FoaKsgZtulnDg
 WYVFy+Urrxz6ZBB3AuDFfKl839+jpBxj4w5VunzlMqQF3kJy9A9cEaBLAKplKKHeM77G
 1Pdg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762727; x=1799367527; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
 b=dNnSTta155GpQefkl0gaC6IZm5bCjJUTOSleSQlhnLYJErsnLWj/ok3vazQUWYTPT5
 rid+92R2fjylz+YNazBdu10kLOfNqAoEvbwxej3TYu4iHK4fTVQkH3F088w5uvctuRyy
 57GK29CM8pKQdp2yHwO+t9P7LRgTZhS961mL7GXQENezj4M1JE4288JRZAHN9MI5ev0A
 LyUYJFJaC7jOa/YX5SwW7QfBCZk1O7SjCfjo02ww9AJ8PAuJJDwCADjBHtq0DaWxzw4k
 hcHaRlmefaOEm3GatN9qz6hqTJXO35nY8LFp5lP0DHHkbP9z4bWJLGs+fW2iT8Cu5zoU
 4C0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762727; x=1799367527;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2OFG/FgivHkDwDuwil+MmKh1h6prOk3OOQTI3Y9HsBs=;
 b=ijcceMkAEj0FCnHWtPVR6+/+Zm5uGGNSM7tBf2eXJeip9VrvK5GwNrcFTRO67teLcC
 LFuyFyjVeooqHCiMnmp0is04RXeKNoWwsSurnRMl8paO7V3wRVuWmYeJiITn2B3tOsXn
 mCXJDj89fuPxEDnJswVM+l4A0kxA9kiJb/MDh9AescUCMitPRvOnq9y4BAKU5UqGQU7U
 VDlI9GGtx8SeK295MGEsRfVkUMy9hTOYE14jvjjYgozjnmCcg3V0ENu+wdrJwl8QPwas
 tnq0p6Yphxkkel4cqcFflQdc82b/ckOAtdczpBGWBHOt2cYBQ8wp5feAgiF7V069Lxru
 9GIg==
X-Gm-Message-State: AB4q+uEfQXZYAnF8STUiEFlOtoaOH1qj/j936YCgK0FTjjWb7LmrLWSh
 RWQ1VQl1TNcZGlUv10NrKC5dw6554FlNW5JzvpEFnyeW3kYAGi7GUraNLGS6YOFJ9RPg5p3K4pA
 d4U7h0N4gD3TjdlnN+ElioomtCFndCbbfAHf0
X-Gm-Gg: AZFdTZdr6kxHhbTEeLiFdJUYo3he+96T07lLl4u/QxIIpkF+lZ243j8HMLBqV8w5V/9
 Z2cQbPXpVZQDDsdedDyGnXumVRRMr63JUQirSfX/vANW/Qadh+nxy1in3euw1dRvPn/MCzHFGbk
 Eb2yyZ6/qjcW0c96MNA3+W1jgMjcTKejxnp1jd19L6ohESgGsKZc1a3EgmB2+mqLGNZ/01SvxN1
 pucRcoz5bfcsZ2ZJ3fZai9GstmTi7CyJhB79q543t+KWk9CEQvyLwx22vbbTvwB8LGCrq/VKd2g
 XgOy4Eg/V0SAyLwEvlEeYsP3OtH73uQhL8HVyIcuckvoauC74VKhdHBX4hSGkCeWo6ELvj2eRn3
 pRdVaEJB92eNoSf99hYQlah9fM+og2cwLNLcoeV094EpWj70upG0V8mNs3ho=
X-Received: by 2002:a17:907:180a:b0:c33:ca5e:8ddb with SMTP id
 a640c23a62f3a-c59ea81b8admr1703988566b.28.1798762726571; Thu, 31 Dec 2026
 16:18:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261231235923.18841-1-operatingsystemsdepression@gmail.com>
 <20261231235923.18841-3-operatingsystemsdepression@gmail.com>
 <sashiko-outbox-294335@kernel.org>
 <CAFGNeahQo_qxTvPo8sBL9xHW3a7rO3dh=pNfoy_dCYGP_a0Keg@mail.gmail.com>
In-Reply-To: <CAFGNeahQo_qxTvPo8sBL9xHW3a7rO3dh=pNfoy_dCYGP_a0Keg@mail.gmail.com>
From: Gabriel Gama <operatingsystemsdepression@gmail.com>
Date: Thu, 31 Dec 2026 21:18:34 -0300
X-Gm-Features: Aa3M54qAbbl96RGXfbPmImgwCrQeugPh1z-aNAqOg6phs67SymzsbzDACuWUO_w
Message-ID: <CAFGNeagRMnCGPzHx9uz7AF0T1bJH8MjHGXc-Mrti8L-PNkpv=Q@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/gma500: Register passive Poulsbo video decoder
 resource
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch is in preparation for a larger series adding native H.264
hardware video decoding support for Poulsbo. The V4L2 consumer is
currently under development!

Thanks!
