Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C6606A327
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 23:00:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIqMb3YD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9CE2010E418;
	Fri, 11 Dec 2026 23:00:36 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD2F510EF37
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 23:00:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 685E145E9B;
 Fri, 11 Dec 2026 23:00:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A031D1F01562;
 Fri, 11 Dec 2026 23:00:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797030029;
 bh=jGT9yrY6ewZSswFdhTBqewUuqD7iccrnmgrpnc10l8Q=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kIqMb3YDhNBmVg1pecqJspEHN7aqkzBjf8HbWVgvABpsDvggHCJWTHf2ylckBHjWx
 pthsB++qj/4wcWxtBh71JAqqVxq5HhT8vJxlek4ojBUj6MydhGCg3z3a9i948WvQeW
 0rq7ekzq6BnNZ5Ycj4edhlkUjW2u+JFYroE71f4I3Xwx28XaKbJfoZL51Zh/TfHIDO
 m2bwcV6ouWTg55i46ga46em5SbctPOhZvFMBTatIP9pT8JqFMCq0vx+n2ORPZzPaCD
 0WhJHWsO0D+Pqo+n5UCc6vc6jH8dAlfSTglG5AbtVO6cjpJuUO6AwXAEqFMp13ju50
 ykYcxgohJXCvA==
Date: Sat, 12 Dec 2026 00:00:26 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Antoni Pokusinski <apokusinski01@gmail.com>
Cc: vigneshr@ti.com, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, aaro.koskinen@iki.fi, andreas@kemnade.info,
 khilman@baylibre.com, 
 rogerq@kernel.org, tony@atomide.com, jmkrzyszt@gmail.com,
 sumit.semwal@linaro.org, 
 christian.koenig@amd.com, phasta@kernel.org, linux-omap@vger.kernel.org, 
 linux-i2c@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v4 0/3] i2c: omap: add support for DMA
Message-ID: <axyAd8qmIWdjGEGZ@zenone.zhora.eu>
References: <20261125184750.57866-1-apokusinski01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125184750.57866-1-apokusinski01@gmail.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Antoni,

> Antoni Pokusinski (3):
>   dt-bindings: i2c: ti,omap4-i2c: Add DMA properties
>   ARM: dts: am33xx-l4: Add missing DMAs for I2C controllers
>   i2c: omap: add DMA support

pushed to i2c/i2c-2.

Thanks,
Andi
