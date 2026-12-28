Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4772606A682
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 09:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=K3IM9eXg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0DC1C10E251;
	Mon, 28 Dec 2026 09:34:11 +0000 (UTC)
Received: from bg5.exmail.qq.com (bg5.exmail.qq.com [43.154.155.102])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 530A610E1D9;
 Mon, 28 Dec 2026 09:34:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
 s=mxsw2412; t=1798450391;
 bh=QcX7YUrfu3o0Jclfm6z9AygZHv0N/q60oonDnyMyO34=;
 h=Mime-Version:Date:Message-Id:Subject:From:To;
 b=K3IM9eXg3k0CTYV3VuszG6DeNdGjCEnC/Nkd00vlcUQfMxifpR+sl0XnsZzFXd7Ub
 2veXv97q2p76GJEuKNt8w/9p+j4LKwSGGETA8hPnzDGSG5kE1XkWQE1O4uX/oBN2MI
 lXui8jieREa1IF+FIkwZZVRddwbDcTVA4XlpNpec=
X-QQ-mid: esmtpsz18t1798450389tbfcfee66
X-QQ-Originating-IP: LV8eQMfgvW1pfczQvRS2ey2EUhlMslPOvTHqMLvOtiE=
Received: from localhost ( [120.237.158.181]) by bizesmtp.qq.com (ESMTP) with 
 id ; Mon, 28 Dec 2026 17:33:06 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14725689287304622146
EX-QQ-RecipientCnt: 13
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 17:33:06 +0800
Message-Id: <DNW9GDTGF0SY.W15ZJPBALMR9@linux.spacemit.com>
Subject: Re: [PATCH v4] drm/imagination: re-check firmware idle state before
 runtime suspend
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
X-Mailer: aerc 0.17.0
References: <20261203-img-pm-autosuspend-v4-1-dfc0874198e5@linux.spacemit.com>
 <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
In-Reply-To: <CAKbEznvSGVet-2BCEsZXC_wKGbcJeNBQu0mmwLXfONzyVYDVTw@mail.gmail.com>
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz6b-0
X-QQ-XMAILINFO: MACXe2l6e7j9G2adhn++/c5oIuWAMA8LFNhBO09EtZc/0jWvpuMuW3Yd
 fEUGuocYnw+asevupMuRgwL6G6g6pOERIEx2EjL5iNjijqiSc22PaY9Js5qSMAQ/M5aD1Kc
 8ePT49JwcWAME+DNttGIcgRnx/s4HAU+IB9P/dsm/HxShn5Xhu2fimHIwDcW8t73T93+X9U
 75xRJFVGjbtddogzS2u7oSEB/3F3SUxy8eCGReAVtODIXQ5AUIEadZu/Rq1E/y2xDVniI+v
 d3YDKBvXzVUs8nTBE9gemGszU4AqMmRInb8uIGLjGsFF2mvxPV5im/p5IJIP6AuMXtFNbse
 sPZ6l1fU4Dk2cmPDtsrVahRcfC6RHeNl2ghI8rG7mKArCfBxTT9Cb6CH1DaugcWWZVwxXFP
 y4BFWYv7M+72nakNLMRnD98auq4YrREocdkNuX8Fob8XvQAa8gecsJF7TA1rCS+kKPdSrjl
 x0eDSVxmXk/jd3em3VjlLVJoYwcfc54PLS0YTzoUVH3kNWOC0gQFTFSIVGAsnplZLKSIFDR
 Qm0TfEoC3IW6IH5wJkB00DJaEVY3+o/dAblMnFapWyjYovixO/qkXp+P1R+a1y/spkY7oEr
 YhYcrVOnJqHXd/mC/EH0h3z4xWlaDE7m6Yp5uZCadtdYd3NvObpQsDAIrgIL2dqJ1QvP4MF
 1uwOEyVD0wuIJHsjBegStZo52C1ZhiKcmLwBgaSG5O2p+yJStMD8XpRj8RV/BDxqRVzVHS3
 XOx16uKfCZWF/3mbF+y0FG9dTrHX7gIh6plcP9WgCYc9NPMwUtJDiIW5uEjRjURuK+Gcgmf
 J2yABgObxltm31LkTLxqnpFRaEc5lM7TvMEjX+cZ9pnuqRPEg+RHQNvyWkM+io35cJTu5FZ
 hbw2rKPG1CiQlqXCZ5ptwFrKMC808CdbdirrhPt0KusLaxZxFXmjaw0/mGAqoonuaQi3US2
 JkPmY6BcQtPax8LAa+trOTKjyBAgHa/GmvrdA+lR7I9kC/YHeIZ+mPxCRv+4dwPoCGsA=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gyeyoung,

Thanks for the review.

On Sun Dec 20, 2026 at 10:33 PM CST, Gyeyoung Baek wrote:
> Hi all,
>
> > @@ -1469,19 +1470,38 @@ static void pvr_remove(struct platform_device *=
plat_dev)
> >         struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> >         struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> >
> > +       pm_runtime_disable(drm_dev->dev);
> > +
> >         WARN_ON(!xa_empty(&pvr_dev->job_ids));
> >         WARN_ON(!xa_empty(&pvr_dev->free_list_ids));
> >
> > -       xa_destroy(&pvr_dev->job_ids);
> > -       xa_destroy(&pvr_dev->free_list_ids);
> > +       /*
> > +        * Power the device off before teardown. If this fails the IRQ =
may remain
> > +        * enabled and its handler can still process firmware commands =
and look
> > +        * up free-list IDs, so the ID arrays must outlive pvr_device_f=
ini(),
> > +        * which releases the IRQ.
> > +        */
> > +       if (!pm_runtime_status_suspended(drm_dev->dev)) {
> > +               int err =3D pvr_power_device_off(pvr_dev);
> > +
> > +               if (!err)
> > +                       pm_runtime_set_suspended(drm_dev->dev);
> > +               else
> > +                       drm_err(drm_dev, "Failed to power the device of=
f (%d)\n", err);
> > +       }
> >
> > -       pm_runtime_suspend(drm_dev->dev);
> >         pvr_device_fini(pvr_dev);
> >         drm_dev_unplug(drm_dev);
> >         pvr_watchdog_fini(pvr_dev);
> >         pvr_queue_device_fini(pvr_dev);
> >         pvr_context_device_fini(pvr_dev);
> >         pvr_power_domains_fini(pvr_dev);
> > +
> > +       /* The IRQ is gone now, so the handlers can no longer look thes=
e up. */
> > +       xa_destroy(&pvr_dev->job_ids);
> > +       xa_destroy(&pvr_dev->free_list_ids);
> > +
> > +       pm_runtime_enable(drm_dev->dev);
> >  }
>
> Looking at it again, pvr_remove() seems to have been wrong from the
> start. It should stop all users first, then power off, then release
> resources: resources are still used while stopping users and powering
> off, and the HW must not be in use when it's powered off. sashiko's
> High seems to point at the same thing.
>
> Currently the power-off comes first. As sashiko mentioned, the IRQ
> thread and the watchdog should probably be stopped before it. For the
> watchdog, I think moving pvr_watchdog_fini() before the power-off
> would do. Does that sound right? I'm not sure about the rest.

Agreed, and I reworked it to:=20

	WRITE_ONCE(pvr_dev->removing, true);
	pvr_watchdog_fini(pvr_dev);
	drm_dev_unplug(drm_dev);
	err =3D pm_runtime_suspend(drm_dev->dev);
	if (err < 0)
		drm_err(drm_dev, "Failed to suspend device (%d)\n", err);

	pm_runtime_disable(drm_dev->dev);
	pvr_device_fini(pvr_dev);
	pvr_queue_device_fini(pvr_dev);
	pvr_context_device_fini(pvr_dev);
	pvr_power_domains_fini(pvr_dev);

	xa_destroy(&pvr_dev->job_ids);
	xa_destroy(&pvr_dev->free_list_ids);
	pm_runtime_enable(drm_dev->dev);

I left the IRQ free after power-off: pvr_power_fw_disable() disables it
before pvr_fw_stop(), and pvr_device_fini() frees it afterwards.

> > +pvr_power_device_off(struct pvr_device *pvr_dev)
> >  {
> > -       struct platform_device *plat_dev =3D to_platform_device(dev);
> > -       struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> > -       struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> > -       int err =3D 0;
> > +       struct drm_device *drm_dev =3D from_pvr_device(pvr_dev);
> > +       int err;
> >         int idx;
> >
> >         if (!drm_dev_enter(drm_dev, &idx))
> > @@ -381,17 +383,38 @@ pvr_power_device_suspend(struct device *dev)
> >         if (READ_ONCE(pvr_dev->fw_dev.initialised)) {
> >                 err =3D pvr_power_fw_disable(pvr_dev, false, true);
> >                 if (err)
> > -                       goto err_drm_dev_exit;
> > +                       goto out;
> >         }
> >
> >         err =3D pvr_dev->device_data->pwr_ops->power_off(pvr_dev);
> >
> > -err_drm_dev_exit:
> > +out:
> >         drm_dev_exit(idx);
> >
> >         return err;
> >  }
>
> As far as I understand, drm_dev_register/unplug() expose the device
> to userspace and pair with probe/remove. drm_dev_enter/exit() seem to
> be the guard used within that window, by paths like ioctls and
> runtime PM callbacks.
>
> pvr_remove() does the unplug itself, so it has no reason to take that
> guard. So how about keeping pvr_power_device_off() as a plain HW power-of=
f
> without enter/exit?
Agreed, will change it.

> > +int
> > +pvr_power_device_suspend(struct device *dev)
> > +{
> > +       struct platform_device *plat_dev =3D to_platform_device(dev);
> > +       struct drm_device *drm_dev =3D platform_get_drvdata(plat_dev);
> > +       struct pvr_device *pvr_dev =3D to_pvr_device(drm_dev);
> > +
> > +       if (!pvr_power_is_idle(pvr_dev)) {
> > +               /*
> > +                * The firmware has not drained the GPU yet. Refresh la=
st_busy so
> > +                * the PM core reschedules the autosuspend and retries =
this callback
> > +                * until the firmware becomes idle.
> > +                */
> > +               pm_runtime_mark_last_busy(dev);
> > +
> > +               return -EBUSY;
> > +       }
> > +
> > +       return pvr_power_device_off(pvr_dev);
> > +}
>
> The enter/exit pair could stay here as in v3. That would also put the
> idle check inside the guard and resolve sashiko's Medium?
Agreed.

BR,
Baihui
