Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D86DA606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:03:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ebqb/olI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B05610E21E;
	Thu, 10 Dec 2026 22:02:57 +0000 (UTC)
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 853D610E21E
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:02:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5A2061A1A29
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 22:02:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 27E0D60861;
 Thu, 10 Dec 2026 22:02:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4098F11ED136A; Thu, 10 Dec 2026 23:02:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796940164; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=mg1TU0PncvjLyxeU7OK07qL8y28+VvNd19681kwCi0g=;
 b=ebqb/olI4TzmwYFdSSrs2R4J7bm541R6JpXZ/rmwK90cQC7Ac8+7QEKkSLORsoRfCtOrUX
 JtG5miCEC2+m6/suJmcdZ9zmU83jT4TBlAuodYZBYoBSoe3cWf7XH7bdYPbhXuR+bl+AQu
 GA6U9unKfFsfr1s96tSyTfiy0Jg90hHfWsdeEznrt+PeMpRC/CZeMCWh/mkj7np2iHYE4A
 ICMRws+phIqa0h+2PZdbL3sP954+HJWVfedgbn54DWqbIeJThMh9ieNCexnpEZ69HYKmzL
 TYHhOpGXH0Rdd8WtQtNdzgZ7ucl3iILn3B+cSDEe1HmqSqIstpeXc+MWNEKnNQ==
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 23:02:43 +0100
Message-Id: <DNHE4IRVH7RF.3B4E82QKR9BZG@bootlin.com>
From: "Luca Ceresoli" <luca.ceresoli@bootlin.com>
Subject: Re: [PATCH v3 1/4] drm/bridge: ite-it66121: check for read errors
 reading IDs
Cc: <dri-devel@lists.freedesktop.org>
To: <sashiko-reviews@lists.linux.dev>, "Luca Ceresoli"
 <luca.ceresoli@bootlin.com>
X-Mailer: aerc 0.22.0
References: <20261210-drm-ite-it66121-log-probe-errors-v3-0-aa52866e5416@bootlin.com>
 <20261210-drm-ite-it66121-log-probe-errors-v3-1-aa52866e5416@bootlin.com>
 <sashiko-outbox-262133@kernel.org>
In-Reply-To: <sashiko-outbox-262133@kernel.org>
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu Dec 10, 2026 at 10:59 PM CET, sashiko-bot wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/bridge: ite-it66121: missing Fixes trailer on bug-fix commit
> --
>
> commit d093eabd98b017fd0ea0a4aef3c7d8bd5c7c9eab
> Author: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
>> drm/bridge: ite-it66121: check for read errors reading IDs
>>
>> it66121_probe() calls regmap_read() four times to read the vendor and
>> device ID registers, without error checking. This leads to silently
>> continuing using invalid ID values when any of the reads fail (which has
>> happened and is being fixed [0]).
>>
>> Adding error checking on all 4 regmap_read()s would be annoying, so swit=
ch
>> to regmap_bulk_read().
>>
>> [0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1=
-02039d66af29@bootlin.com/
>>
>> Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
>
> [Severity: Low]
> This fixes the unchecked regmap_read() calls in it66121_probe() that were
> introduced with the driver.  Should this include:
>
>   Fixes: 988156dc2fc9 ("drm: bridge: add it66121 driver")

No, I don't think it should. The fix is in another series [0], as said in
the cover letter, and it has a (correct) Fixes tag.

[0] https://lore.kernel.org/lkml/20261105-drm-ite-it66121-fix-reset-v2-1-02=
039d66af29@bootlin.com/

Luca

--
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
