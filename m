Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F089D606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LQ/IED5f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 523731125BA;
	Wed, 16 Dec 2026 08:51:39 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8FD01125B9;
 Wed, 16 Dec 2026 08:51:32 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 229CD612FA;
 Wed, 16 Dec 2026 08:51:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264601F01562;
 Wed, 16 Dec 2026 08:51:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797411091;
 bh=o4Q/r2QxNPqn/MojZ4bCJOZNG9npxJcqp4s3GnWpiEA=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=LQ/IED5fP2EYY4RBpF6IhVr3ZP8KMFfKfYgFo0dq+2fHZAEIXZFVlSfsiG1JIhvox
 7UTtI4bSTdgYURX77lZ9F5F30+khJ0r8GL9rEY4ftK3YtLCWIw0KvPWjyj0fN0ZUZI
 Cvi5TQ72XZPFnGOrBWzz7+5f03prMY/mRnndKkaHAFzulboY+30UDV9r7ns5zpsUb8
 uswu8/gfW3c7yQj+KuvqFCJFX+s8SzIOI/30838a0efblLDnPoC1I3Lb3PkjbXphud
 J1RwOLxKOmoSIkbR3HaKHHAy8v1dV0dX1bPkdHf6a1wur5pPt3ldssxZm/ok6KU5Sp
 J8Od26WDyutnA==
Date: Wed, 16 Dec 2026 09:51:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Roman Linev <admin@mswin.me>
Cc: andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 
 lumag@kernel.org, jonathan@marek.ca, freedreno@lists.freedesktop.org, 
 robin.clark@oss.qualcomm.com, dri-devel@lists.freedesktop.org,
 abhinav.kumar@linux.dev, 
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
Message-ID: <20261216-resourceful-fat-ara-a2adee@quoll>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-2-admin@mswin.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261215115827.1302369-2-admin@mswin.me>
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 02:58:26PM +0300, Roman Linev wrote:
> The SC8180X MDSS binding requires the generic 7 nm DSI PHY compatible,
> which selects the v4.1 configuration. The downstream SDMshrike display
> description identifies both PHYs as v4.0. Using the v4.0 configuration
> restored readable scanout on the Huawei MateBook E Go LTE.

So was this ever working or not? Are the devices compatible? This will
have impact on the DTS users.

> 
> Allow the existing SM8150 v4.0 PHY compatible and use it in both
> examples. Keep the old value as deprecated for existing device trees.
> The generic 7 nm PHY schema already describes both compatibles.
> 
> Fixes: fd5c9b3c99da ("dt-bindings: display/msm: describe MDSS on SC8180X")
> Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583
> Signed-off-by: Roman Linev <admin@mswin.me>
> ---
> An OpenAI coding assistant compared the sources and prepared this
> change after checking the DTS correction against the parent schema.
> 
>  Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)


Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830

Best regards,
Krzysztof

