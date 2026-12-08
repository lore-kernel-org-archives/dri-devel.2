Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DFEE606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:25:20 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B045710FAD3;
	Tue,  8 Dec 2026 14:25:19 +0000 (UTC)
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0693410FAD3
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 14:25:17 +0000 (UTC)
Received: from edelgard.fodlan.icenowy.me (unknown [112.94.103.171])
 by APP-01 (Coremail) with SMTP id qwCowADXAPtEExhrhQSJAg--.2468S2;
 Tue, 08 Dec 2026 22:25:09 +0800 (CST)
Message-ID: <ef04852ad598d33cd77f77d01a6fd9f4487fe95c.camel@iscas.ac.cn>
Subject: Re: [PATCH v3 0/5] drm/verisilicon: misc fixes
From: Icenowy Zheng <zhengxingda@iscas.ac.cn>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Simona
 Vetter	 <simona@ffwll.ch>, Dmitry Baryshkov
 <dmitry.baryshkov@oss.qualcomm.com>,  Joey Lu <a0987203069@gmail.com>, Han
 Gao <gaohan@iscas.ac.cn>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Cc: David Airlie <airlied@gmail.com>
Date: Tue, 08 Dec 2026 22:25:08 +0800
In-Reply-To: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowADXAPtEExhrhQSJAg--.2468S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Cr43Zw48Ar4rJFW3Xw1DJrb_yoW8Gw17pF
 43tFs0yFWDXF4SgasrJr48t3yfAF4xtayxWr1rKr40vwn0yw4UXa48KryxWFWDXrZ3Gw1f
 tr4IkrZ7ury0yFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
 9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
 0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
 A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
 jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I
 8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
 64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
 Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1l
 c7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr
 1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE
 14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7
 IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E
 87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0x
 ZFpf9x07j0fOwUUUUU=
X-CM-SenderInfo: x2kh0wp0lqwv3d6l2u1dvotugofq/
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E5=9C=A8 2026-11-18=E4=B8=89=E7=9A=84 23:34 +0800=EF=BC=8CIcenowy Zheng=E5=
=86=99=E9=81=93=EF=BC=9A
> This patchset fixes several problems. The first one fixes a bug when the
> firmware did a modeset with different mode than the one picked by Linux,
> and others are fixing problems pointed by Sashiko.
>=20
> During the reviewing process of previous revisions of this patchset, I
> found that the atomic_enable/atomic_disable hooks are not suitable
> because of poor off-screen plane process, so I dropped both hooks and
> let atomic_update handle everything now.

Applied to drm-misc-fixes.

Thanks,
Icenowy

>=20
> Changes in v3:
> - Remove atomic_disable along with atomic_enable.
>=20
> Changes in v2:
> - Reworked the fix for atomic_disable NULL dereference.
> - Fixed the problem that clearing FB_EN would prevent showing
>   bound-but-invisible planes.
>=20
> Icenowy Zheng (4):
>   drm/verisilicon: disable the output before enabling it
>   drm/verisilicon: nuke planes' atomic_enable hooks
>   drm/verisilicon: check old state CRTC in plane atomic_disable
>   drm/verisilicon: nuke planes' atomic_disable hooks
>=20
> Joey Lu (1):
>   drm/verisilicon: fix DC8200 primary plane disable clearing FB_EN
>=20
>  drivers/gpu/drm/verisilicon/vs_bridge.c       |  8 ++++
>  drivers/gpu/drm/verisilicon/vs_cursor_plane.c | 40 +++++++---------
>  .../gpu/drm/verisilicon/vs_primary_plane.c    | 48 ++++++++-----------
>  3 files changed, 44 insertions(+), 52 deletions(-)

