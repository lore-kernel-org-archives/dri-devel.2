Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47A7606A684
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 19:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j1kivQ4c
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 292B310E371;
	Mon, 28 Dec 2026 19:24:10 +0000 (UTC)
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com
 [209.85.128.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 183B410E371
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 19:24:03 +0000 (UTC)
Received: by mail-yw1-f180.google.com with SMTP id
 00721157ae682-8b8f515db4bso46922957b3.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 11:24:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798485843; cv=none;
 d=google.com; s=arc-20260327;
 b=foHtenqsneRO6EESUtGMCNYIqUurX7NzDpi+PjJHaG/zvjhpveHuWsdBW+4gowI3nQ
 tOn4t5Pr1uZoV+2MfP+Zn37DUG4qJwbmQMkHdW5ZaIqFybhyHDuVYJailg/wN4ocCsUJ
 2SnUOX8zmfIyklUeat2G8ukM3bv3F7YoeG3fiEQuCVy4mdTIluz5XI7975vYaX1diYZO
 Ochle8ZQMrCpqpCmUqcW1hfXE4xI6JabwB8zZJ4UTNw+s2XPgfVgnyKeZRTyLcAJHa1s
 8qGEnOmqjqqgbi2Va07ChCv8Sr78Xe2k6GJJEMdXsbTIhzETcOH3MCBj1mzt/uuqlrbQ
 P0YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
 fh=rL9RCjvQc7DJMsj6klOlCOGEq/OwaKFQXd7s+i9avIQ=;
 b=HruiBufQt7J6H44agiQqtsNCEBxFkzRYEuz2J+sPCS4x56xoI3vjj5xFCzLvJARSqE
 Atodlfmcn8iLzCmbPXpQJUQ/35/ucNhsco1CYBMNC/MK/0xggsvpoGGZ00iMS0aDXo+h
 LAB5M6j1s7mXPbO4/eHqD0sQs9Uk29X010sn2hR9CrkciSi/2T8ixevMla70EVvOnHe5
 DMDhmD80SjAewbbT3Hcb7FjyyiQrysdS71xXSaUc+N6yVE1sOuZSqYxvaAyVHbfzwSAt
 P65G/XUFeRkJN25+72VEPMClJMe1jB7mnY/iz81OI/t+CKInz39FQPajdaCerwXEcrYQ
 IvCw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1798485843; x=1799090643;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
 b=j1kivQ4ckG8Jiwun4r4BIQf4VasyaYqndB0WoaOBRAZHPRAjiq7I/NHfpnE7J/Iq2p
 9s5HgFNdHEx/2MrSKNgyZ0DEC1xUZUfwqENTy0n/tKfyF27+qsuZ9OPO17ERyvgikcQ4
 9bKTytpffDgPtGhr2cPC8Le7UhTPoaXLC2GOdcDtS6ZuXu6x18iOSNwwjW0he2Qf3lw6
 YZ4uRwJ02VUxkzhVgGcdxrArqYZJtaShAcXvj9v84PHPVLTiDMmd42XmOoqyNyQ28a/4
 lcCkZjxwgivjL75lIWUAItYqRSv+Eu7BY+qahzA6gS2HzDdZOINf7ciLYGkx3suJbSdk
 9nmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798485843; x=1799090643;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=e8GTVEXtIw9vxThqshsOlrzzTI/n7E557be0aNUCeRs=;
 b=EGhaSfPbSHkqLzZLIjCHuKrXHVkjkkURNXQVJfRHTKrO8jA9ix9RmMokh5zqCBUeBe
 vHN0GOeAnUOGbQUv3GwnsRTdnW+9SJRAJ6/qDSw2zOqvI3dXkqJJJFLObPh6rz/2Dgj7
 kT0qfLS1tRPfiS2wD+UCXyjwEtvoTy03wzYeyqyiQUtB+XrDSy270u3FTiHW/hM3/1+g
 v/UMqUtaNLHOcUxHzWwitD6dtDVa8mT9X+8HGdngPR38S5r91Of52oYgaspB+S1RGnzu
 NrbJKGmIyGewhL/XQjvEDlT74uJ0JgvJr4c48WXPSTZpmqbfBt3PNc5hUuDVhbZzZMEV
 jiXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFR3F9wu/g1IBk3Fiapi98InG3ReN07cAijxAQseqHGj9SRUtemT9CyW1tgy/Tcvgx+kQ8XI5Pctho=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGCVtA16WvHmdpKS19UW40zEc0PXXoTJc6xtiuF4pmJwQ4YIbwQ
 hAUvocoeQqiKhPfTlX+9hExR0ybwt0QFPrfG0bTxcUjXkfYn/cbB/ALGUHnLLjqHmTEw//FgrqH
 6RqJdmCimr4/KfTDG1Cg9qccRGTVDb2WBtzkxTK32YQ==
X-Gm-Gg: AZFdTZfwOoVAlO7paDthPN3jHZWtDtoBIOdmm/4XpBj2CfT8/okXKC3RxJatxnuM7ls
 rK4rPPPXoOkJ8wAscgdGlU4B0dawLlM+Oe41rsKNZRzj7PIz0GjJIcqPHkji7CIkMH4KRS5YZsO
 TiCkKcPn4SrALVfhQY6wmikB+Eqjp5ealX+btgvrHJJsemEVNOVgD1bCV0Z9QUDPF73qstUQlBa
 d1wyeKZIyulHIVwBzbT2NHDl5Jih9NfwpINHBConm8yxM/LJxirluUMkyBBY+hZXOgNmo+KUL4N
 YDvRH0Lp5XBB4Mfcqx41FyYBt0mkrBuL1WbFe+dZsNSUhFpayGOJ4FbYWiHOk91BpFhDD4fhcZS
 B9mndTsAgFKNLO5+hICznVlGsmBJLpzPEK6IVkGAuJ4+DhatTBzIj3DjSOtkMT54jO1/0tR0iWQ
 M7xZiZOl3/15liiOOoBhirjD+aRZuBgrETyQOh
X-Received: by 2002:a05:690c:ec8:b0:8b9:d6f:7344 with SMTP id
 00721157ae682-8b9193bc6e6mr47513937b3.100.1798485842804; Mon, 28 Dec 2026
 11:24:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1797916149.git.gahing@gahingwoo.com>
 <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
In-Reply-To: <19644a7d6b1f11f0012b357f27de168c117dc87c.1797916149.git.gahing@gahingwoo.com>
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 28 Dec 2026 15:23:26 -0400
X-Gm-Features: Aa3M54rzL2pOmHXShGbMzJwD5WjOLSeVWrDuLs2EEKX2UFh11H9uKoMT09W3h80
Message-ID: <CAPGwodqfA6Mszidym2qnpsL-BYqKJmaBkomLjZ-md4oNU-E+=w@mail.gmail.com>
Subject: Re: [PATCH v19 5/7] accel/rocket: add RK3576 NPU (RKNN) support
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
 zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
 alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
 jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 at 01:31, Jiaxing Hu <gahing@gahingwoo.com> wrote:
> Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> Chaoyi Chen confirmed:
>
>   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock-chips.com/
>
> Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> registers.xml, and use it on the RK3576. Count the cores in rocket_drv.c
> against the match table, not only the RK3588 compatible.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Assuming Tomeu is happy with the register being defined in this way
(will have to agree with Mesa):

Reviewed-by: Daniel Drake <ddrake@baylibre.com>
