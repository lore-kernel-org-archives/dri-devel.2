Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC244606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 19:03:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l4a4AG2D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B3AD10E788;
	Mon,  7 Dec 2026 19:03:04 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 10F4410E788
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 19:02:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 656156240A;
 Mon,  7 Dec 2026 19:02:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04BD1F0093B;
 Mon,  7 Dec 2026 19:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796670176;
 bh=JN2TQxGjas2uqIhaKA2j2JHQDdW9RIVUdIedpVRfURA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=l4a4AG2Dna+z59zQnxakHH/l4e5fZwTZ2cbvpbvByrD/0QUXaHTgcwVeXqvcDsucv
 jnUbdLpu7ofvOFuKEBKpJNxXpZjDpbcuvrjbvmseqCQgJIrGNQxtavS0YChnKpQClH
 xz0VoVHKc3qeji/6TF2Fv7dtFg1aN5jYJtiqZ6pWwUJw0p1e/17mgqWThEj6nOCC49
 3zycWkIuVPvhmACnAWO6sjryWXiRbeFtr9AR8eYnS1+FdIhMLtkKXStwlaKHxL/phG
 KxNi7cI9s64zp44VDtbSDwaITVexpjxYSjq2z9V0CSoC/TTY25mPy2gezr/JweLzPc
 L/UJVpksNorAg==
Date: Mon, 7 Dec 2026 13:02:54 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Samuel Holland <samuel@sholland.org>, conor+dt@kernel.org,
 devicetree@vger.kernel.org, maarten.lankhorst@linux.intel.com,
 Andre Przywara <andre.przywara@arm.com>, tzimmermann@suse.de,
 airlied@gmail.com, linux-arm-kernel@lists.infradead.org,
 krzk+dt@kernel.org, dri-devel@lists.freedesktop.org,
 linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>,
 mripard@kernel.org, simona@ffwll.ch, p.zabel@pengutronix.de,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: display: sun4i-tcon: Add R40 TCON LCD
Message-ID: <179667017367.2469972.7666713905773605438.robh@kernel.org>
References: <20261126214433.3562326-1-jernej.skrabec@gmail.com>
 <20261126214433.3562326-2-jernej.skrabec@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126214433.3562326-2-jernej.skrabec@gmail.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 26 Nov 2026 22:44:23 +0100, Jernej Skrabec wrote:
> R40 TCON LCD is similar to the A83T one: it has a TCON clock, which it
> also provides as pixel clock, and separate LCD and LVDS resets.
> 
> Add a compatible for it. H616 TCON LCD is compatible with it.
> 
> Signed-off-by: Jernej Skrabec <jernej.skrabec@gmail.com>
> ---
>  .../devicetree/bindings/display/allwinner,sun4i-a10-tcon.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

