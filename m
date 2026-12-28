Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ED0606A693
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 14:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EG6OHSkt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 057BF10EEFC;
	Mon, 28 Dec 2026 14:12:25 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB65710E230;
 Mon, 28 Dec 2026 14:12:18 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 65FC842B6D;
 Mon, 28 Dec 2026 14:12:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23BC1F000DA;
 Mon, 28 Dec 2026 14:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1798467138;
 bh=or/rw1Rrgs0EtlK4WCsYVPNvasz8QqBwJOd9M1c+CLQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=EG6OHSktWSTVeqh+4Kwh//GQnSSpoKz6Mw/KM396II/eK51dhkT1uqKLQXShFhP6V
 4PTvTYGb3C/Rd+oG6OG/50s+3zDY0yGVjSaRgdaIBCTbiy8WjliFVNEBSlLbViyLCa
 ldgqN4+e334m3NaU9t2saNcHSW5VrPRYOFlMMn3k=
Date: Mon, 28 Dec 2026 15:12:52 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 robin.clark@oss.qualcomm.com, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Liviu Nicoara <lnicoara@thinkoid.org>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
 Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 regressions@lists.linux.dev, Burke Cates <burke.cates@gmail.com>
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <2026122845-coconut-slip-f121@gregkh>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
 <20261225122724.9187-1-lnicoara@thinkoid.org>
 <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>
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
X-Spam-Status: No, score=-6.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 08:14:02AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 13:27, Liviu Nicoara wrote:
> > On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> >> Sadly this missed 7.4 final. Wondering how many people will be affected
> >> by this -- and if the answer is "likely quite a few or many" I wonder if
> >> we should we ask the stable team to pick this up rather sooner that later.
> >>
> >> Burke, Liviu, what do you think?
> > 
> > Yes, please -- it is well worth getting into 7.4.y stable sooner rather
> > than later.
> 
> Greg, Sasha, could you please pick up the following commit for 7.4.y:
> 
> 190629f1cdcd98 ("drm/msm/dp: skip the link teardown after a failed enable")
> 
> For the reasoning see the quote below or earlier messages in this thread.

Now queued up, thanks.

greg k-h
