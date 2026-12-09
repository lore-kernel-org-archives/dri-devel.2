Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C5A606A323
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XO+9bNie
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FD17112926;
	Thu, 10 Dec 2026 09:36:12 +0000 (UTC)
Received: from mail-ed2-f10.google.com (mail-ed2-f10.google.com
 [74.125.228.74])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AA7010EC63
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 20:06:35 +0000 (UTC)
Received: by mail-ed2-f10.google.com with SMTP id
 4fb4d7f45d1cf-6b85f086202so630330a12.1
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 12:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796846794; x=1797451594; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
 b=XO+9bNieugjhwxHDPuvOCRoKY/Im2U9CDCNoeOSlFKK/EAfkh/I/ZoCUVG17FBM9ko
 FnChpyTdjGrniusL7QuuKyV6bKYFwVl3nRe4giD0ORKYB4Gq83Wflvz990YKWLpnVQGx
 s3ToENQvAS8hmu41KCnDCMiAgUozBA+zHyv0TqPYipsDp1kU112lAlyblQRGxwQ2X8FA
 IKcjsgz8LiC+AQbzu4PKnyGg1FdAsopM50kC8B8arOwCnzKO9OIo0p7yrDFIUT8gAiJb
 z2+MVM2E31d8ucnUR7ibwJMIM0c02oMhfmXxUAmuHkfeXELKpE4kpos74w+CyT7s1Jqa
 RDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796846794; x=1797451594;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=bqj0bgU+HgE5QXo0dohn8hSTT/2KOPxnBjXrayGtCvk=;
 b=TYm+tORW2mSSpjZb8JV5T+NSazraolhD9OC2DSFYRCyD7K/yhZleCHfL8h6bJ6jMLD
 fjK4Tog5gnx5J+iFdjkbNw7sATkEasTvVFNiv0iitS46I1yKtzXiqUwsblbv7yMCpL45
 cf78D/WwUCMBeO0Opom8jYJgdeQFPM20QC3LH8ctfRWVniKqsvOSzIjY0ZuGjUx+UESb
 XtP3Co9zl5o4o/vyJ7kpAUZoR5JvBqi/uaWeFo/+2SBjHq/w1td7gLK/9dSdD9F5XGFC
 EjbtYRQFhVHe+OzsaZ6iR4luP8oOrEeYn2PA122JLb8Pjw8A1jG/z/sXota5KJbgUE4x
 8KkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErESDJEeybAA7Y1rXWeZqsAvSM6ACXg6YIXBdgFJ4QgObPRuGl1SSYbaHi7jjH/U3UaYc5tdYJliSLk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGdS2Nt6sl4P3QTncbAMPqn5ZJ3niHGeRtKyGqKFvwDOalcXPgH
 BLTunWjRoxZp4P0FYKDsCEZxkK60WamDWkz7p35CZ6thpsFjgWBAgbvM
X-Gm-Gg: AZFdTZe0gzAo3v6OSsQEU2zICw7xFBxsGZSiiGWS2kT3hEkHKGOpb0DXZtWJ+OXVlr/
 Pb42hRCrgL0AzQxzy7Z5cevO2zqDbR0nYfmXFbYpK8sgo/83mUdBL5TPAVIkk6I4ArcTfw7/pMf
 tt8gvb2s6yZbw3B/zJjVCmov9FHMQzhC5hJcxBRjEAtDa1zdeLOUpjC2Tkz2yJi9Qbh+Bx7ITPL
 tlHvmGxDR2LIfGioGzSkzvPLhsXdJr395Fm/XaD8XH9LAeX1u3Tyg81X0fX5F6RVOMSzvUGcur/
 YOiQbcNH2OL9ow/kw8zufy2iqwZs/pUH0VnJYdOcih3nWfCoKFidYM+7YNksaq6Mqlk73tO0jIs
 dxBgV52gs9JzZJIoKgwC46KAPliWGtRBs9bBX3vqdtbBZ358EaFq9Thrvoe1F/Bf7jsNFvvluGg
 vKshm2A1x0pgP9kDdZ25jiOyjbpFUWl8uAYHiorPbqjK7fXNIvRww1QBM9DI58WavoH0qrwLB+S
 M3rr6blCFdAkQwXSWBQFAzve2SPRvwLHSTIaSwlb5pWrVUycBlYasI71aRhvf8qDC3PEq3Jc0b4
 yMMEKciLm5w0b/+9r+7G868qYddTUHmAvMSfBCdTtgnZ7vCvEttKJmFihhex7B2bPQEI/Ao6Qk+
 DT84cvMExkVr+Qes2ve97R2LpBU2MbaTrScrRb4qcTarMxw==
X-Received: by 2002:a05:6402:4148:b0:6bc:a422:faaf with SMTP id
 4fb4d7f45d1cf-6be65e55577mr2134877a12.16.1796846793574; 
 Wed, 09 Dec 2026 12:06:33 -0800 (PST)
Received: from zhongyuan-p1.home
 (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net.
 [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66660a10sm984915a12.26.2026.12.09.12.06.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:06:33 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: Val Packett <val@packett.cool>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 dri-devel@lists.freedesktop.org, ~postmarketos/upstreaming@lists.sr.ht,
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/panel: Add atomic versions of panel ops
Date: Wed,  9 Dec 2026 21:06:32 +0100
Message-ID: <20261209200632.359421-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
References: <fjrm77kea7efb3xpxsqajrki7uzlhvbtwfyjvgnhznt5pisjfj@tfkmlodkjpw6>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 10 Dec 2026 09:35:43 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Val,

I'm working on mainline support for the Xiaomi 13 Ultra (SM8550). Its panel
is a 1440x3200 command mode AMOLED with DSC and a Novatek controller (the
same f0 55 aa 52 08 page select as your NT37701), and it has the same kind
of per-rate DCS sequences. So I have the same need for the mode in the panel
ops: my local driver is a bridge only so that it can see the mode for
60/90/120 Hz.

Are you planning a v2 along the lines Dmitry suggested (connector state
instead of the CRTC, migrating the callers like 5ade071ba13e)? I'd be glad
to test it on this panel, or to help with it if you are short on time.

One more thing that may be worth keeping in mind for the design. The panel
is LTPO, and msm already registers the self-refresh helper on every DPU CRTC
(for eDP PSR). With my bridge driver marking the connector self-refresh
aware and switching the controller to its idle refresh mode on the disable
that enters self refresh (and back on the enable that leaves it), plus the
DSI manager keeping the link up across it, the phone drops to idle refresh
about a second after the screen goes still and comes back at 120 Hz on the
next frame. On a still screen that is about 90 mA less (-25%) than staying
at 120 Hz, with no visible artefacts. For drm_panel this would need the
atomic ops to be told about self-refresh transitions for panels that ask
for it, while panel_bridge skips the panel ops in self refresh today. It
would be nice if the new ops left room for that.

Thanks,
Zhongyuan
