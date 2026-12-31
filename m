Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A55D606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 22:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=BfjGLLVm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74C2F10E8A8;
	Thu, 31 Dec 2026 22:59:38 +0000 (UTC)
X-Greylist: delayed 943 seconds by postgrey-1.36 at gabe;
 Thu, 31 Dec 2026 22:59:32 UTC
Received: from outbound.mr.icloud.com (mr-2001f-snip4-3.eps.apple.com
 [57.103.68.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B57A10E8A8
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 22:59:32 +0000 (UTC)
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-7 (Postfix) with ESMTPS id
 3334118002C9; Thu, 31 Dec 2026 22:43:45 +0000 (UTC)
X-ICL-RepId: 01a2ce46-055b-7780-9d26-a0346fe2928d
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai;
 t=1798757028; x=1830293028; bh=DijAaaB0/OOHOM30tnNEPHUDbg8YgO0gWP+RkkNn1Hw=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type:x-icloud-hme;
 b=BfjGLLVmX9FFwIm6+z6iSfHmL8+fgdlBAl4udQwJptOAv2ChriGWd3UJrcwfWDYkoe9iF1PG7AyYAYZWRwwzkWyutXDEfYEHEfydxsdEpBpLPlWN2jXoQ/ESBdX2RmuxacUk8jcAKe8fGvDN2ugHT92d92iu/33JEpZ8bd2NT5P0NK6HROD4uA4m5Bo3vV34yhtJj89IVnmVzHJhMWZlMMX626v+VA89oe00DfZmCeLJoGOEAYuvYDJ7LNmO+Adg9BUUXFfzOW4+FWkPF7sGwy5eFqALgU8z8fy09w0HiQZTvuNlU+k8L13TLLz9dT+t6tQ/+yx3NkN1QvAySfz7KA==
mail-alias-created-date: 1440949576000
Received: from localhost.localdomain (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-7 (Postfix) with ESMTPSA id
 42CBD18002F1; Thu, 31 Dec 2026 22:43:37 +0000 (UTC)
From: Aleksei Riapolov <tsbol@icloud.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Dave Stevenson <dave.stevenson@raspberrypi.com>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Iago Toral Quiroga <itoral@igalia.com>,
 Eric Anholt <eric@anholt.net>,
 =?UTF-8?q?Andr=C3=A9=20Almeida?= <andrealmeid@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>,
 Mario Kleiner <mario.kleiner.de@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/5] drm/vc4: Fix async page flip lifetime and
 validation
Date: Fri,  1 Jan 2027 02:43:32 +0400
Message-ID: <20261231224332.55844-1-tsbol@icloud.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA5MCBTYWx0ZWRfX+GlYMSwhofEZ
 ImXFBMEcT7Y39Ltqus+uiDBIT8DMtE8FV+sGiIA+bB6hWQIoU2L+LxSgYqm3YLiafrCarZOKf/3
 psbh3Hv2/tn+gHFlwYS/OGw8Qs+OjB0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA5MCBTYWx0ZWRfX8xDCPYxCr651
 FlVLurkjAg2TQpnLuhCkwhmHUw/eZCKCjJ2jpNu7atlfb6yPdjy0sblnoJR0cvh5++NiAUXupXz
 /Xxjkk4fuuEl6NTahHw/+o58wqDtt11dbsJC3eNZy+i6omUhZX4B4fBzjfo/xV3VMD1g6nY8BzV
 79msBpCUW1o0TinDZm+/QR3eXwmsr/kfKesZSJP/KTA1q7HEQqXZKUAHmI3OTWl6he0u0Sc3jix
 vXqYziXX8lvLakU7GqmBXcpWm6SEtqWLjjY3lBnSMHThsR8McEJHAof3WiefvSl8w9lIQz9tltG
 MoSSOLVOo3D7OKYT5NcmOg27ZEKaxQKY6qNWFcnSA4Y0goi4lE11dHvnzHdUEQ=
X-Proofpoint-GUID: n7W8zivtkfmgVcvKci6WOcFadWd8Y1kR
X-Proofpoint-ORIG-GUID: n7W8zivtkfmgVcvKci6WOcFadWd8Y1kR
X-Authority-Info-Out: v=2.4 cv=FcSiV5+6 c=1 sm=1 tr=0 ts=6b36daa2
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=RjkQatE54OUA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22
 a=w6eoiOq8FMKi7_Tv2IgA:9 a=QEXdDO2ut3YA:10 a=NWVoK91CQySWRX1oVYDe:22
X-JNJ: AAAAAAABIIWLIghn5qZmsTwINMgoOSppT/sR+mvIF2EEAeZkYEVavewJJc3M1SdRg2a3lj
 3cEv8Lzd1FK4qTEaOECUi+/AA8rWJhzrASMmc1FDbOSke0l5pKqKJD3q4nxOxhUNmBZT/1
 LooMUGlJvh8Cdw2GHVIkQ8JBjT3JHK8y1wqcZW3NIeTY+SIhypJFWnvS1sWe86FX6p3fry
 59ks/9dib3IBzyMnFwWySmtOdibWeUBvcQVE3L81gmDUMqCIlSRgcRg7fTTcWduWFRsmVZ
 Popr1k/py2jC9b0XNYO5stLdVp3uCmjN6ZKGVCDNWZL2HhfbwU5e1Sr6p+AFsVBatxwWHr
 sIlygKe2G9ca3EaMXa31HgNJAP7TxBc7BjivOm1WeD1xhau1WLPelae3d7Sju0S1OOnFMu
 jkBd43q4YTrRvu5XFThnBt693tM0XxY+xv8Kmkr/Es97ooCP3Nh+utw5035ivUiIG0LkxD
 m0+vmjtIoEPOxPoXMwCX64RAoo9Hsrv9Kjc6I0VynQCOlguIs1To0l2PBhH3DkfdQbsODI
 yTZ4+2ehK2f68Ea46w/YJ1FRefHKNvfskPHiT6/woatZO3A7UbSipUdWLdv2lhZt7CnhUf
 nuSG3oHj3iWR57OryOudRvsP1732GLzzQ321nKlISyqUaPDyNsSPR+fb+0dn6JjpSJ4Wz0
 4meVmbd+dhZIPbYV1G/w8CEEyOHZhJLnpQnNUjyzQIQw68LpoOXbm002hIoUrDPUYYacJ4
 21iVSIBPj7pNes44GGBxOjuzyiHPZtRdPJVx+hhtLQqHGi8SW7q243OuS1rTTs1mvjWyyT
 ifg7fWdaGfv1r3PbIbP6bYc8hoXdXVduxrx63NaXjtz11fDogvq8WClIL60oVeVSNBMQXv
 A+bHNUCH3IdfKrJ6NqZ/yq981qlj7j8S2hQ2TXlvx6Jr7IUxF75+GlvyYeXq4Cgr1Xx1/+
 IgbLFYRvwg0mO5YiQP6CKpU7ZPpBJvV2eLZea3FlF8AD62o+MamEl702luP8u3UmkRstmy
 RE8qFfo8+2YOdUpxNFmlCRX6gYYytMPLSXRMXwyV7qYCs2+sZ4TsvqdRPdbjAa9nK+36Ic
 3N6EYK+nO+OqRgfDuLx2dDNKwoz3bN+L0KCMjPfp1MUNpTzxVygEqp2wtgvJq8QhvIHdmd
 PHn6y57xZ/xCWbiZxRsULlTGNFCIATovLL6TPk60KhPsgYjR9TNamm949ITEDSvULBiKx7
 dxcstUUNOhSviEe0XY2qca4WZIx35YfJF8T+P07lqebP9Yjhfe+lUPE1Uy6VZkYXEo5nFj
 vtgQOWtWR+7MpJoPhN6Fu7sFA6Bbhw7zzKpiB4VvDAl7Onjr7CoE9XU82UPEmkgrZdvKdl
 hh1YZQVSYVT+8Roc76nJAxWTBWTv4vZfG4eNQK0P3S+xY5OqV4mcOYHxwdLgkvGxLHaNZb
 F5vUU0bqfsQYPSuUbaKLbHN75pVUYRdg5ufw==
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
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

two async page flips crash the kernel in vc4 on BCM2712, with and without
this series.

1. Atomic async flip of an overlay that is off. The ioctl calls
   atomic_async_check() before atomic_check(), so patch 4 comes too late.
   vc6_plane_mode_set() then reads state->fb->format with fb == NULL.

     NULL pointer dereference at virtual address 0000000000000048
     pc : vc6_plane_mode_set+0x5c/0xbb0 [vc4]
     lr : vc4_plane_atomic_async_check+0x48/0x168 [vc4]

2. Legacy async flip after two atomic commits with the primary plane off
   screen (crtc_x >= hdisplay). dlist_count is 0, so duplicate_state()
   sets dlist to ZERO_SIZE_PTR, and vc4_plane_async_set_fb() reads it.
   The check in patch 2 does not look at visibility.

     NULL pointer dereference at virtual address 0000000000000024
     pc : vc4_plane_async_set_fb+0xb0/0x160 [vc4]

Proposed fix:

  vc4_plane_atomic_async_check(), before the mode_set call:
	if (!new_plane_state->fb)
		return -EINVAL;

  vc4_async_page_flip_common(), at the start:
	if (!vc4_plane_dlist_size(plane->state))
		return -EINVAL;

Tested on a Raspberry Pi 5 (BCM2712 D0) with rpi-7.4.y at 3e8f79254681
(7.4.0), stock and with this series applied (patch 3 is already there,
patch 4 needed a small manual rebase). Both crashes reproduce in both
cases. With the fix on top, both requests return -EINVAL, and legacy
async flips of a visible primary plane still work. Mainline has the same
code, but I have not run it.

Could you add the two checks to the next version? I can also send them
as a separate patch, and share the reproducer.

Regards,
Aleksei Riapolov
