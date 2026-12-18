Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E8C606A6A2
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cixtech.com header.i=@cixtech.com header.a=rsa-sha256 header.s=smtp-int header.b=MJC90aRe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6895D10E54B;
	Fri, 18 Dec 2026 12:32:09 +0000 (UTC)
Received: from smtp.cixtech.com (smtp.cixtech.com [140.207.15.114])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B42EC10E54B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cixtech.com;
 s=smtp-int; t=1797597230;
 bh=S8xxva4ThpC2oCA53EXJgyB2wQoeT9mq5ot1WPwLUys=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=MJC90aResyDSuwTj9NWp7I1WMBxIv/SsgDkj0c5LJoKXKaZ6JdxSKTkbfBxB+mRe7
 6IcBSWWAmtqc6OicfSWIf5KHmUHg0ml8hP7y4lrtDmyTKlEWcWx3RsVSPds29rtDv5
 HlDcXHWVUSQ3U4u4FvFWBm2arV6gbRBN1MHr81iwJWRqPtJKM12/um9PekRJMXc0kX
 rOJ4l9OG9xCkZfVPdDp6E7yTwnjOiW17ReD9qYIW533vxxttJ7k1wL1k/QehefYIfB
 fXTvfAprIJr5ZEbyYQePrrAOLrY3h6I/yXWezcTFZQI34muisxuCjfdMX/wjcUpLLL
 qUAbyfKRuejTg==
Date: Fri, 18 Dec 2026 20:31:25 +0800
From: Cunyuan Liu <cunyuan.liu@cixtech.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: boris.brezillon@collabora.com, steven.price@arm.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, gary.yang@cixtech.com,
 fugang.duan@cixtech.com, daniel.almeida@collabora.com,
 aliceryhl@google.com, p.zabel@pengutronix.de, daniel@fooishbar.org,
 akash.goel@arm.com, karunika.choo@arm.com, lukas.zapolskas@arm.com,
 chris.diamand@arm.com, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
 cix-kernel-upstream@cixtech.com, robin.wang@cixtech.com
Subject: Re: [PATCH v6 5/5] arm64: dts: cix: Add GPU support for Sky1 Orion O6
Message-ID: <ayUnnesj7fqnn0G_@cix>
References: <20261218113245.3008548-1-cunyuan.liu@cixtech.com>
 <20261218113245.3008548-6-cunyuan.liu@cixtech.com>
 <ayUf6gUYQ3f6jLoq@e142607>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayUf6gUYQ3f6jLoq@e142607>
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

Hi Liviu,

On 2026-12-18 11:58:34 +0000, Liviu Dudau wrote:
> On Fri, Dec 18, 2026 at 07:32:45PM +0800, Cunyuan Liu wrote:
> > Add the Sky1 Mali GPU node with its registers, interrupts, clocks,
> > external reset and GPU power domain.
> > 
> > Keep the node disabled in the SoC file and enable it on Orion O6.
> > 
> > Signed-off-by: Cunyuan Liu <cunyuan.liu@cixtech.com>
> 
> Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
> 
> Do you want me to include the patch if I push the rest of the series
> via drm-misc-next?
>

Yes, please include patch 5 and push the whole series via drm-misc-next.

Thanks a lot for reviewing the whole series.

Best regards,
Cunyuan
