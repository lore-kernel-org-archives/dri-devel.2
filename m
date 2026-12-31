Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD87606A687
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=P1AlSp5A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0836810F2E0;
	Thu, 31 Dec 2026 07:38:13 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D7A7210F2E0;
 Thu, 31 Dec 2026 07:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1798702641;
 bh=1mbeg+dSlEGS6TRFczPcWEbfaGcim833m3juYz987kg=;
 h=Mime-Version:Date:Message-Id:From:To:Subject;
 b=P1AlSp5Al7i4yhkmhWSpMziCf191waUgmM6r/JXc7Adk+S5cRKEbXLKLqBL8ari+p
 fCUK5hE/7+4TccsAqgY1gfia971oxfxtQXrKipc2vLYEXQrxZ3deLnf1aCpUJRoHy8
 XJZjNA/pRfnV2SLcRc7J0EARCkdD7qggIGx0Up5Y=
X-QQ-mid: zesmtpgz8t1798702639tfcdb10a8
X-QQ-Originating-IP: 0/chxjOCf2QVb0H6PGqcCeQZQaEu4yIFQD8HCzblqiw=
Received: from localhost ( [120.237.158.181]) by bizesmtp.qq.com (ESMTP) with 
 id ; Thu, 31 Dec 2026 15:37:17 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16835464174678263911
EX-QQ-RecipientCnt: 13
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 15:37:17 +0800
Message-Id: <DNYQVCBJ633V.27Y7XDJ4OJX7Y@linux.spacemit.com>
From: "Baihui Liang" <liangbaihui@linux.spacemit.com>
To: "Gyeyoung Baek" <gye976@gmail.com>
Cc: "alessio.belle" <alessio.belle@imgtec.com>, "luigi.santivetti"
 <luigi.santivetti@imgtec.com>, "maarten.lankhorst"
 <maarten.lankhorst@linux.intel.com>, "mripard" <mripard@kernel.org>,
 "tzimmermann" <tzimmermann@suse.de>, "airlied" <airlied@gmail.com>,
 "simona" <simona@ffwll.ch>, "imagination"
 <imagination@lists.freedesktop.org>, "dri-devel"
 <dri-devel@lists.freedesktop.org>, "linux-kernel"
 <linux-kernel@vger.kernel.org>, "troy.mitchell"
 <troy.mitchell@linux.spacemit.com>, "Brajesh.Gupta"
 <Brajesh.Gupta@imgtec.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
X-Mailer: aerc 0.17.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
 <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
 <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
 <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
In-Reply-To: <CAKbEznsWfxcOMNviAtrtGHNbXWXj0d3Yzm6bFu3EM7gViNGL9A@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MG0eYPcxdOU4vjhWi1A4uZmjYHAZC10FhHSM2guM+G/1NFoLEIurh3n0
 p2ohdhB+GU7hhCfojyxdJUfX0Se/AQ3f+sH9JMFujXPaGwBteUE3at2FPy/xFWqkIQ7WyYI
 uquGPAl1v1f90jLR5G97AxF1AaLcZ5dG8SB/dX1LoiCpNNnNZdcm2xD76UM8hz8SUL6oKhJ
 745EuspHHJ5ShZYK73eNaGP7dRkNT9ccR0duFfrEEbA2Q7GRyubMxntYWz4226oERfD/0T8
 XEaxNg0t3Cvw+pa3DHyLnx59KJrtv+7lPad1Fpw85IqMewJM9x3Z9ws1LDAHTHh/kt7v78a
 /GEWO9RLXFf/Ny0FXtPbiBNpcXzcWIB/b5NI5XonToE2r+80adMfLf/dCCAa2lv2530UsSc
 5G3zF+8N59G9cAiBqjV9oCYngbS4uwYKHoPzeaw49lUIplCdDXiM53aSSYMN8r1leAt2QU1
 GSsTFtQVfzyprW7gUhQVrUFj4ctQimkvucMAL/GFIquL4fzeS+0DPi7lLefpEZA6USqYb28
 ZRXkRhkc7VqoiaD4lQBYqS9bE7MvA1wLay80XJionOqR/j5X2MJKqCdenTdPZQNbhuYjaFF
 q+CKXCk3fpexMeIKTX1u4q0wQDIclIUXhDW8hkHm25kwbEwJJwa9aUsXgy1/4DyBX36fBo+
 ZGuFaH8Xsvi9Gy/Gd3H4pmX3tK/atJiJ/bnRBegGPQR7k2i0EfwB2SF+M8g3NOOxR93Li5A
 yo3MqblH3KVTt4t9goRLhBzSP0W7SGejhLtKRSUz1GJiWhNUHWULqiE6QGn0es3/z9rbmZB
 rFwmJDvYllO54gv9FOqb2E9E/irdKBVDHirbKXj2asePOBixGVrnakHfk645ZgwSUk0lL4K
 43JFY93vezP4sU8jwBYs+9jX2azXdOcdhOqXLuN4B7Kx8Pasns2zWIGNp2veRf+j7ch4TOn
 WEWUnSd0vMOGg1apKwlUlmAIvUnLUJDx5uy8/bZxdnZxxKpN1cXfDdyotgzR/47HW6Oi3S/
 N3EPpO7iE0sRIIXOSl
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gyeyoung,

> > Agreed, and I reworked it to:
> >
> >         WRITE_ONCE(pvr_dev->removing, true);
> >         pvr_watchdog_fini(pvr_dev);
> >         drm_dev_unplug(drm_dev);
> >         err =3D pm_runtime_suspend(drm_dev->dev);
> >         if (err < 0)
> >                 drm_err(drm_dev, "Failed to suspend device (%d)\n", err=
);
> >
> >         pm_runtime_disable(drm_dev->dev);
> >         pvr_device_fini(pvr_dev);
> >         pvr_queue_device_fini(pvr_dev);
> >         pvr_context_device_fini(pvr_dev);
> >         pvr_power_domains_fini(pvr_dev);
> >
> >         xa_destroy(&pvr_dev->job_ids);
> >         xa_destroy(&pvr_dev->free_list_ids);
> >         pm_runtime_enable(drm_dev->dev);
> >
>
> I've only looked at the suspend part so far.
> My understanding of the planned v5 is:
> 1. The suspend callback is guarded by drm_dev_enter/exit().
> 2. pvr_remove() unplugs the device, then calls pm_runtime_suspend().
>
> These two seem to conflict. pm_runtime_suspend() ends up calling the
> pvr suspend callback, which will have the enter/exit() pair. Once the
> device is unplugged, drm_dev_enter() fails and the callback returns
> early, so pvr_remove() would not power off the GPU.

Thanks for pointing this out. My original idea was to use the
removing flag to bypass the drm_dev_enter() check during removal.
Sorry I didn't make that clear in my previous reply.

> I think 1 is right. pvr_remove() is the side that always unplugs the
> device, while the suspend callback is the side that has to check
> whether it has been unplugged, so it needs enter/exit().
>
> So 2 seems to be the one to change. I think having pvr_remove() call
> pvr_power_device_off() directly, instead of going through the suspend
> callback, might solve this. What do you think?

That would bypass the runtime PM usage-count check, though, which
was one of Sashiko's concerns with v4.

On second thought, I'd prefer to keep this patch focused on
autosuspend and address the removal ordering separately.

For v5, I've kept the original removal order, with
pm_runtime_suspend() before drm_dev_unplug(). The removing flag
now only skips the firmware idle check, leaving the DRM guard
and runtime PM checks intact.

Does that sound reasonable?

Thanks,
Baihui

