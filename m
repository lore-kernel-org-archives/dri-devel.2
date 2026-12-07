Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA77F606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=maintainer.cc header.i=@maintainer.cc header.a=rsa-sha256 header.s=fe-54a0ea1b23 header.b=gjyfC+xU;
	dkim=pass (1024-bit key) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=J4GI04ci
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFC0610FC44;
	Tue,  8 Dec 2026 15:44:34 +0000 (UTC)
X-Greylist: delayed 380 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 21:28:23 UTC
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.66])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93C3610F6A2
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 21:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maintainer.cc;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=fe-54a0ea1b23; t=1796678903;
 bh=1xPj5hjP696zFc6cOGeCHO1MHTmM56gAxRfvbKy6vR8=;
 b=gjyfC+xUroWCGE9SDtK1iDbW6Qung0zy3PmlAFJr6YOlE1NIdEaVMV0zfq/l3Srcw07ga7xow
 1vLf17XdwAIewSgkubEDRMZZJiBCmB/6c009Y2O4F93cPOUYwQ/m3TX6dwjVvQ2f0tKRC5yQF17
 CssbcmqsE52IpJY53+T9uHE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=MIME-Version: Content-Transfer-Encoding: Content-Type: References:
 In-Reply-To: Date: Cc: To: From: Subject: Message-ID: CFBL-Address:
 CFBL-Feedback-ID; q=dns/txt; s=default; t=1796678903;
 bh=1xPj5hjP696zFc6cOGeCHO1MHTmM56gAxRfvbKy6vR8=;
 b=J4GI04ciOXm0CAdmqxDV1lb6MOZ9SFvcM6yQBHiRzcxAop0EqMiu5NidQxiPz8zqST50i3lpd
 2uClKq9sDYzjmEmF4uV/QNnc1gPUoINqMbVVa8y5D6Y7PrEkcCmd1yP42UvHggQe76/X31pkFFL
 l9xNvjDw5juRjmePnmsh5Gk=
CFBL-Feedback-ID: 6b17237910987beb208e45f7:d57443bfc38234f0aff185ef78a05a9d
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b17237910987beb208e45f7
X-Forward-Email-Sender: rfc822; lyude.paul@maintainer.cc,
 smtp.forwardemail.net, 121.127.44.66
X-Forward-Email-Version: 2.19.48
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
Message-ID: <d1afe795a97ae88bdb5c14ec7a44d28ece6acce9.camel@maintainer.cc>
Subject: Re: [PATCH v14 1/2] drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method
 for head timing readback
From: Lyude Paul <lyude.paul@maintainer.cc>
To: Munique Feitoza <muniquefeitoz4@gmail.com>,
 nouveau@lists.freedesktop.org, 	dri-devel@lists.freedesktop.org
Cc: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Date: Mon, 07 Dec 2026 16:22:00 -0500
In-Reply-To: <20261207195943.6803-2-muniquefeitoz4@gmail.com>
References: <20261207185448.18860-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-1-muniquefeitoz4@gmail.com>
 <20261207195943.6803-2-muniquefeitoz4@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- Please use a cover letter in the future
- These patches are huge.
- How was this written? Was an LLM used here?
- What kind of testing have you (please, without asking an LLM) done on
real hardware?
- What kind of setups have you actually tested this on (e.g. with DP,
HDMI, DP MST, etc.?

On Mon, 2026-12-07 at 16:59 -0300, Munique Feitoza wrote:
> Add NVIF_HEAD_V0_STATE and nvif_head_state() to expose the hardware
> head
> timings and pixel clock already read by nvkm_head_func.state() to the
> DRM client layer, together with the scanout structure (interlaced or
> progressive), the sync polarities and the output pixel depth.
>=20
> To make the readout usable without regressing runtime paths:
> - split out a lightweight nvkm_head_func.timing() callback for
> =C2=A0 nvkm_uhead_mthd_scanoutpos() so vblank hardirq only performs the
> =C2=A0 existing raster timing BAR0 reads without extra clock/OR reads or
> =C2=A0 64-bit divisions;
> - widen nvkm_head_state.hz to 64 bits for Blackwell's 35-bit pixel
> =C2=A0 clock, read the upper bits and ADJ1000DIV1001 in
> gb202_head_state(),
> =C2=A0 and use div_u64() on it in nv50.c so 32-bit builds still link;
> - apply ADJ1000DIV1001 only to custom pixel clocks in nv50, gf119 and
> =C2=A0 gv100 head state, computing the clock and depth_valid in local
> =C2=A0 variables before single stores so concurrent readers cannot race;
> - decode the pixel clock MODE field (CLK_25/CLK_28/CLK_CUSTOM) on
> nv50
> =C2=A0 and gf119, reporting 0 Hz for a head without a raster so that
> =C2=A0 nv50_disp_super_2_1() keeps skipping PLL programming for it;
> - read the interlaced state on all chips, and all valid PIXEL_DEPTH
> =C2=A0 encodings and sync polarities on gf119 and later;
> - expose sync polarities, pixel depth (with depth_valid so BPP_24_422
> =C2=A0 and BPP_18_444NP are not confused with DEFAULT or 4:4:4), GSP-RM
> =C2=A0 status, and a peek mode via nvif_outp_inherit_*() so callers can
> =C2=A0 validate head/OR state before acquiring the IOR;
> - guard nv50_disp_super_2_2_dp() against zero dp.nr/dp.bw and update
> =C2=A0 ior->tmds.high_speed for single-link SCDC-capable TMDS outputs in
> =C2=A0 nv50_disp_super_2_2() so Supervisor 2 handles inherited modes;
> - drop the spurious WARN_ON(1) on valid PIXEL_DEPTH encodings that
> can
> =C2=A0 be seen when reading back firmware state.
>=20
> Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/dispnv50/disp.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 | 13 ++-
> =C2=A0drivers/gpu/drm/nouveau/include/nvif/head.h=C2=A0=C2=A0 | 19 +++++
> =C2=A0drivers/gpu/drm/nouveau/include/nvif/if0012.h |=C2=A0 7 ++
> =C2=A0drivers/gpu/drm/nouveau/include/nvif/if0013.h | 23 ++++++
> =C2=A0drivers/gpu/drm/nouveau/include/nvif/outp.h=C2=A0=C2=A0 | 22 +++++-
> =C2=A0drivers/gpu/drm/nouveau/nvif/head.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 30 +++++++
> =C2=A0drivers/gpu/drm/nouveau/nvif/outp.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 39 ++++++---
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/g94.c=C2=A0=C2=A0=C2=A0 | 11 +=
++
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/gb202.c=C2=A0 | 44 +++++++----
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/gf119.c=C2=A0 | 41 +++++++---
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/gv100.c=C2=A0 | 40 +++++++---
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/head.h=C2=A0=C2=A0 | 63 ++++++=
++++++++-
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/ior.h=C2=A0=C2=A0=C2=A0 |=C2=
=A0 5 ++
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/nv50.c=C2=A0=C2=A0 | 79 ++++++=
++++++++++-
> --
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/outp.c=C2=A0=C2=A0 |=C2=A0 4 +=
-
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/outp.h=C2=A0=C2=A0 |=C2=A0 4 +=
-
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/tu102.c=C2=A0 |=C2=A0 1 +
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/uhead.c=C2=A0 | 36 ++++++++-
> =C2=A0.../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c=C2=A0 | 18 ++++-
> =C2=A0.../nouveau/nvkm/subdev/gsp/rm/r535/disp.c=C2=A0=C2=A0=C2=A0 |=C2=
=A0 5 +-
> =C2=A020 files changed, 422 insertions(+), 82 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> index e91130f93db670..5a8dbd5c73317b 100644
> --- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
> +++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
> @@ -2695,22 +2695,27 @@ nv50_display_read_hw_or_state(struct
> drm_device *dev, struct nv50_disp *disp,
> =C2=A0	struct nv50_head_atom *armh;
> =C2=A0	const u32 encoder_mask =3D drm_encoder_mask(&outp->base.base);
> =C2=A0	bool found_conn =3D false, found_head =3D false;
> +	struct nvif_outp_inherit_info info;
> =C2=A0	u8 proto;
> =C2=A0	int head_idx;
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	switch (outp->dcb->type) {
> =C2=A0	case DCB_OUTPUT_TMDS:
> -		ret =3D nvif_outp_inherit_tmds(&outp->outp, &proto);
> +		ret =3D nvif_outp_inherit_tmds(&outp->outp, false,
> &info);
> +		proto =3D info.proto;
> =C2=A0		break;
> =C2=A0	case DCB_OUTPUT_DP:
> -		ret =3D nvif_outp_inherit_dp(&outp->outp, &proto);
> +		ret =3D nvif_outp_inherit_dp(&outp->outp, false,
> &info);
> +		proto =3D info.proto;
> =C2=A0		break;
> =C2=A0	case DCB_OUTPUT_LVDS:
> -		ret =3D nvif_outp_inherit_lvds(&outp->outp, &proto);
> +		ret =3D nvif_outp_inherit_lvds(&outp->outp, false,
> &info);
> +		proto =3D info.proto;
> =C2=A0		break;
> =C2=A0	case DCB_OUTPUT_ANALOG:
> -		ret =3D nvif_outp_inherit_rgb_crt(&outp->outp,
> &proto);
> +		ret =3D nvif_outp_inherit_rgb_crt(&outp->outp, false,
> &info);
> +		proto =3D info.proto;
> =C2=A0		break;
> =C2=A0	default:
> =C2=A0		drm_dbg_kms(dev, "Readback for %s not implemented
> yet, skipping\n",
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/head.h
> b/drivers/gpu/drm/nouveau/include/nvif/head.h
> index 3ec36999e9560d..5f0ce740b88644 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/head.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/head.h
> @@ -18,6 +18,25 @@ nvif_head_id(struct nvif_head *head)
> =C2=A0	return head->object.handle;
> =C2=A0}
> =C2=A0
> +struct nvif_head_state {
> +	u64 hz;
> +	u16 htotal;
> +	u16 hsynce;
> +	u16 hblanke;
> +	u16 hblanks;
> +	u16 vtotal;
> +	u16 vsynce;
> +	u16 vblanke;
> +	u16 vblanks;
> +	bool interlaced;
> +	bool sync_valid;
> +	bool nhsync;
> +	bool nvsync;
> +	u8 depth;
> +	bool depth_valid;
> +};
> +
> +int nvif_head_state(struct nvif_head *head, struct nvif_head_state
> *state);
> =C2=A0int nvif_head_vblank_event_ctor(struct nvif_head *, const char
> *name, nvif_event_func, bool wait,
> =C2=A0				struct nvif_event *);
> =C2=A0#endif
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> index bde9bfae8d11f4..3c4b32af160ed0 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/if0012.h
> @@ -129,6 +129,13 @@ union nvif_outp_inherit_args {
> =C2=A0		__u8 or;
> =C2=A0		__u8 link;
> =C2=A0		__u8 head;
> +		__u8 peek;
> +		__u8 sync_valid;
> +		__u8 nhsync;
> +		__u8 nvsync;
> +		__u8 depth;
> +		__u8 depth_valid;
> +		__u8 gsp;
> =C2=A0		union {
> =C2=A0			struct {
> =C2=A0				// TODO: Figure out padding, and
> whether we even want this field
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> index 6756c7467ae4ef..7f6c319b388189 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/if0013.h
> @@ -16,6 +16,7 @@ union nvif_head_event_args {
> =C2=A0};
> =C2=A0
> =C2=A0#define NVIF_HEAD_V0_SCANOUTPOS 0x00
> +#define NVIF_HEAD_V0_STATE=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 0x01
> =C2=A0
> =C2=A0union nvif_head_scanoutpos_args {
> =C2=A0	struct nvif_head_scanoutpos_v0 {
> @@ -32,4 +33,26 @@ union nvif_head_scanoutpos_args {
> =C2=A0		__u16 hline;
> =C2=A0	} v0;
> =C2=A0};
> +
> +union nvif_head_state_args {
> +	struct nvif_head_state_v0 {
> +		__u8=C2=A0 version;
> +		__u8=C2=A0 interlaced;
> +		__u8=C2=A0 sync_valid;
> +		__u8=C2=A0 nhsync;
> +		__u8=C2=A0 nvsync;
> +		__u8=C2=A0 depth;
> +		__u8=C2=A0 depth_valid;
> +		__u8=C2=A0 pad07;
> +		__u64 hz;
> +		__u16 htotal;
> +		__u16 hsynce;
> +		__u16 hblanke;
> +		__u16 hblanks;
> +		__u16 vtotal;
> +		__u16 vsynce;
> +		__u16 vblanke;
> +		__u16 vblanks;
> +	} v0;
> +};
> =C2=A0#endif
> diff --git a/drivers/gpu/drm/nouveau/include/nvif/outp.h
> b/drivers/gpu/drm/nouveau/include/nvif/outp.h
> index bc122a5ba7df78..5ebd4548f43224 100644
> --- a/drivers/gpu/drm/nouveau/include/nvif/outp.h
> +++ b/drivers/gpu/drm/nouveau/include/nvif/outp.h
> @@ -71,10 +71,24 @@ int nvif_outp_load_detect(struct nvif_outp *, u32
> loadval);
> =C2=A0int nvif_outp_acquire_dac(struct nvif_outp *);
> =C2=A0int nvif_outp_acquire_sor(struct nvif_outp *, bool hda);
> =C2=A0int nvif_outp_acquire_pior(struct nvif_outp *);
> -int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8
> *proto_out);
> -int nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out);
> -int nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out);
> -int nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out);
> +struct nvif_outp_inherit_info {
> +	u8 proto;
> +	bool sync_valid;
> +	bool nhsync;
> +	bool nvsync;
> +	u8 depth;
> +	bool depth_valid;
> +	bool gsp;
> +};
> +
> +int nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
> +			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
> +			=C2=A0=C2=A0 struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
> +			=C2=A0=C2=A0 struct nvif_outp_inherit_info *info);
> +int nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
> +			 struct nvif_outp_inherit_info *info);
> =C2=A0
> =C2=A0void nvif_outp_release(struct nvif_outp *);
> =C2=A0
> diff --git a/drivers/gpu/drm/nouveau/nvif/head.c
> b/drivers/gpu/drm/nouveau/nvif/head.c
> index f00e01d232db43..c2b4ca699a2eaf 100644
> --- a/drivers/gpu/drm/nouveau/nvif/head.c
> +++ b/drivers/gpu/drm/nouveau/nvif/head.c
> @@ -26,6 +26,36 @@
> =C2=A0#include <nvif/class.h>
> =C2=A0#include <nvif/if0013.h>
> =C2=A0
> +int
> +nvif_head_state(struct nvif_head *head, struct nvif_head_state
> *state)
> +{
> +	struct nvif_head_state_v0 args;
> +	int ret;
> +
> +	args.version =3D 0;
> +
> +	ret =3D nvif_object_mthd(&head->object, NVIF_HEAD_V0_STATE,
> &args, sizeof(args));
> +	if (ret)
> +		return ret;
> +
> +	state->hz=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D args.hz;
> +	state->htotal=C2=A0 =3D args.htotal;
> +	state->hsynce=C2=A0 =3D args.hsynce;
> +	state->hblanke =3D args.hblanke;
> +	state->hblanks =3D args.hblanks;
> +	state->vtotal=C2=A0 =3D args.vtotal;
> +	state->vsynce=C2=A0 =3D args.vsynce;
> +	state->vblanke =3D args.vblanke;
> +	state->vblanks =3D args.vblanks;
> +	state->interlaced =3D args.interlaced;
> +	state->sync_valid =3D args.sync_valid;
> +	state->nhsync =3D args.nhsync;
> +	state->nvsync =3D args.nvsync;
> +	state->depth =3D args.depth;
> +	state->depth_valid =3D args.depth_valid;
> +	return 0;
> +}
> +
> =C2=A0int
> =C2=A0nvif_head_vblank_event_ctor(struct nvif_head *head, const char
> *name, nvif_event_func func,
> =C2=A0			=C2=A0=C2=A0=C2=A0 bool wait, struct nvif_event *event)
> diff --git a/drivers/gpu/drm/nouveau/nvif/outp.c
> b/drivers/gpu/drm/nouveau/nvif/outp.c
> index 8cf4775a0a1eb5..8676bfae104382 100644
> --- a/drivers/gpu/drm/nouveau/nvif/outp.c
> +++ b/drivers/gpu/drm/nouveau/nvif/outp.c
> @@ -352,54 +352,66 @@ nvif_outp_acquire_dac(struct nvif_outp *outp)
> =C2=A0
> =C2=A0static int
> =C2=A0nvif_outp_inherit(struct nvif_outp *outp,
> -		=C2=A0 u8 proto,
> +		=C2=A0 u8 proto, bool peek,
> =C2=A0		=C2=A0 struct nvif_outp_inherit_v0 *args,
> -		=C2=A0 u8 *proto_out)
> +		=C2=A0 struct nvif_outp_inherit_info *info)
> =C2=A0{
> =C2=A0	int ret;
> =C2=A0
> =C2=A0	args->version =3D 0;
> =C2=A0	args->proto =3D proto;
> +	args->peek =3D peek;
> =C2=A0
> =C2=A0	ret =3D nvif_mthd(&outp->object, NVIF_OUTP_V0_INHERIT, args,
> sizeof(*args));
> =C2=A0	if (ret)
> =C2=A0		return ret;
> =C2=A0
> -	outp->or.id =3D args->or;
> -	outp->or.link =3D args->link;
> -	*proto_out =3D args->proto;
> +	if (!peek) {
> +		outp->or.id =3D args->or;
> +		outp->or.link =3D args->link;
> +	}
> +	info->proto =3D args->proto;
> +	info->sync_valid =3D args->sync_valid;
> +	info->nhsync =3D args->nhsync;
> +	info->nvsync =3D args->nvsync;
> +	info->depth =3D args->depth;
> +	info->depth_valid =3D args->depth_valid;
> +	info->gsp =3D args->gsp;
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> =C2=A0int
> -nvif_outp_inherit_lvds(struct nvif_outp *outp, u8 *proto_out)
> +nvif_outp_inherit_lvds(struct nvif_outp *outp, bool peek,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct nvif_outp_inherit_info *in=
fo)
> =C2=A0{
> =C2=A0	struct nvif_outp_inherit_v0 args;
> =C2=A0	int ret;
> =C2=A0
> -	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS,
> &args, proto_out);
> +	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_LVDS,
> peek, &args, info);
> =C2=A0	NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> proto:LVDS] ret:%d", ret);
> =C2=A0	return ret ?: args.head;
> =C2=A0}
> =C2=A0
> =C2=A0int
> -nvif_outp_inherit_tmds(struct nvif_outp *outp, u8 *proto_out)
> +nvif_outp_inherit_tmds(struct nvif_outp *outp, bool peek,
> +		=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct nvif_outp_inherit_info *in=
fo)
> =C2=A0{
> =C2=A0	struct nvif_outp_inherit_v0 args;
> =C2=A0	int ret;
> =C2=A0
> -	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS,
> &args, proto_out);
> +	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_TMDS,
> peek, &args, info);
> =C2=A0	NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> proto:TMDS] ret:%d", ret);
> =C2=A0	return ret ?: args.head;
> =C2=A0}
> =C2=A0
> =C2=A0int
> -nvif_outp_inherit_dp(struct nvif_outp *outp, u8 *proto_out)
> +nvif_outp_inherit_dp(struct nvif_outp *outp, bool peek,
> +		=C2=A0=C2=A0=C2=A0=C2=A0 struct nvif_outp_inherit_info *info)
> =C2=A0{
> =C2=A0	struct nvif_outp_inherit_v0 args;
> =C2=A0	int ret;
> =C2=A0
> -	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP,
> &args, proto_out);
> +	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_DP, peek,
> &args, info);
> =C2=A0	NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> proto:DP] ret:%d", ret);
> =C2=A0
> =C2=A0	// TODO: Get current link info
> @@ -408,12 +420,13 @@ nvif_outp_inherit_dp(struct nvif_outp *outp, u8
> *proto_out)
> =C2=A0}
> =C2=A0
> =C2=A0int
> -nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, u8 *proto_out)
> +nvif_outp_inherit_rgb_crt(struct nvif_outp *outp, bool peek,
> +			=C2=A0 struct nvif_outp_inherit_info *info)
> =C2=A0{
> =C2=A0	struct nvif_outp_inherit_v0 args;
> =C2=A0	int ret;
> =C2=A0
> -	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT,
> &args, proto_out);
> +	ret =3D nvif_outp_inherit(outp, NVIF_OUTP_INHERIT_V0_RGB_CRT,
> peek, &args, info);
> =C2=A0	NVIF_ERRON(ret && ret !=3D -ENODEV, &outp->object, "[INHERIT
> proto:RGB_CRT] ret:%d", ret);
> =C2=A0	return ret ?: args.head;
> =C2=A0}
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> index 843a2661ce9d8e..37043a7f8d787f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/g94.c
> @@ -285,6 +285,17 @@ g94_sor_state(struct nvkm_ior *sor, struct
> nvkm_ior_state *state)
> =C2=A0	}
> =C2=A0
> =C2=A0	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
> +	{
> +		u8 depth;
> +		bool valid;
> +
> +		nvkm_ior_state_depth(ctrl, &depth, &valid);
> +		state->depth =3D depth;
> +		state->depth_valid =3D valid;
> +	}
> =C2=A0	nv50_pior_depth(sor, state, ctrl);
> =C2=A0}
> =C2=A0
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> index d0360610f9fad3..cba954b799d93c 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gb202.c
> @@ -88,7 +88,7 @@ gb202_sor_hdmi_gcp(struct nvkm_ior *sor, int head,
> bool enable)
> =C2=A0 * heads 0x800 apart (see NVCA7D_HEAD_SET_*(a) in clca7d.h).
> =C2=A0 */
> =C2=A0static void
> -gb202_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +gb202_head_timing(struct nvkm_head *head, struct nvkm_head_state
> *state)
> =C2=A0{
> =C2=A0	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> =C2=A0	const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id *
> 0x800;
> @@ -106,21 +106,36 @@ gb202_head_state(struct nvkm_head *head, struct
> nvkm_head_state *state)
> =C2=A0	data =3D nvkm_rd32(device, 0x682070 + hoff);
> =C2=A0	state->vblanks =3D (data & 0xffff0000) >> 16;
> =C2=A0	state->hblanks =3D (data & 0x0000ffff);
> -	/* Bit 31 is ADJ1000DIV1001, not a HERTZ bit. We don't have
> enough bits
> -	 * to add the full clock in hz on Blackwell (35 bits), but
> state->hz
> -	 * is unused and obsolete under GSP so this is fine.
> -	 */
> -	state->hz =3D nvkm_rd32(device, 0x68200c + hoff) & 0x7fffffff;
> +}
> +
> +static void
> +gb202_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +{
> +	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> +	const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id *
> 0x800;
> +	u32 data, lo, hi;
> +	u64 hz;
> +
> +	gb202_head_timing(head, state);
> +	state->interlaced =3D (nvkm_rd32(device, 0x682008 + hoff) &
> 0x3) =3D=3D 1;
> +	lo =3D nvkm_rd32(device, 0x68200c + hoff);
> +	hi =3D nvkm_rd32(device, 0x6820c0 + hoff);
> +	hz =3D (u64)(hi & 0xf) << 31 | (lo & 0x7fffffff);
> +	if (lo & BIT(31))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D hz;
> =C2=A0
> =C2=A0	data =3D nvkm_rd32(device, 0x682004 + hoff);
> -	switch ((data & 0x000000f0) >> 4) {
> -	case 5: state->or.depth =3D 30; break;
> -	case 4: state->or.depth =3D 24; break;
> -	case 1: state->or.depth =3D 18; break;
> -	default:
> -		state->or.depth =3D 18;
> -		WARN_ON(1);
> -		break;
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000004);
> +	state->or.nvsync =3D !!(data & 0x00000008);
> +	{
> +		u32 enc =3D (data & 0x000000f0) >> 4;
> +		u8 depth =3D enc <=3D 8 ? nvkm_disp_pixel_depth(enc + 1)
> :
> +			=C2=A0=C2=A0 enc =3D=3D 9 ? 16 : enc =3D=3D 10 ? 18 : 0;
> +
> +		state->or.depth =3D (enc =3D=3D 3 || enc =3D=3D 10) ? 0 :
> depth;
> +		state->or.depth_valid =3D true;
> =C2=A0	}
> =C2=A0}
> =C2=A0
> @@ -160,6 +175,7 @@ gb202_disp_intr(struct nvkm_inth *inth)
> =C2=A0
> =C2=A0static const struct nvkm_head_func
> =C2=A0gb202_gsp_head =3D {
> +	.timing =3D gb202_head_timing,
> =C2=A0	.state =3D gb202_head_state,
> =C2=A0	.rgpos =3D gv100_head_rgpos,
> =C2=A0	.vblank_get =3D gb202_head_vblank_get,
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> index 83a1323600ae78..54dfa453f0ae40 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gf119.c
> @@ -420,7 +420,7 @@ gf119_head_rgclk(struct nvkm_head *head, int div)
> =C2=A0}
> =C2=A0
> =C2=A0static void
> -gf119_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +gf119_head_timing(struct nvkm_head *head, struct nvkm_head_state
> *state)
> =C2=A0{
> =C2=A0	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> =C2=A0	const u32 hoff =3D (state =3D=3D &head->asy) * 0x20000 + head->id
> * 0x300;
> @@ -438,23 +438,42 @@ gf119_head_state(struct nvkm_head *head, struct
> nvkm_head_state *state)
> =C2=A0	data =3D nvkm_rd32(device, 0x640420 + hoff);
> =C2=A0	state->vblanks =3D (data & 0xffff0000) >> 16;
> =C2=A0	state->hblanks =3D (data & 0x0000ffff);
> -	state->hz =3D nvkm_rd32(device, 0x640450 + hoff);
> +}
> +
> +static void
> +gf119_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +{
> +	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> +	const u32 hoff =3D (state =3D=3D &head->asy) * 0x20000 + head->id
> * 0x300;
> +	u32 data, mode;
> +	u64 hz;
> +
> +	gf119_head_timing(head, state);
> +	state->interlaced =3D (nvkm_rd32(device, 0x640408 + hoff) &
> 0x1) =3D=3D 1;
> +	data =3D nvkm_rd32(device, 0x640454 + hoff);
> +	mode =3D (data & 0x00300000) >> 20;
> +	data =3D nvkm_rd32(device, 0x640450 + hoff);
> +	hz =3D data & 0x7fffffff;
> +	if (data & BIT(31))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D nvkm_head_clk_hz(state, mode, hz);
> =C2=A0
> =C2=A0	data =3D nvkm_rd32(device, 0x640404 + hoff);
> -	switch ((data & 0x000003c0) >> 6) {
> -	case 6: state->or.depth =3D 30; break;
> -	case 5: state->or.depth =3D 24; break;
> -	case 2: state->or.depth =3D 18; break;
> -	case 0: state->or.depth =3D 18; break; /*XXX: "default" */
> -	default:
> -		state->or.depth =3D 18;
> -		WARN_ON(1);
> -		break;
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000008);
> +	state->or.nvsync =3D !!(data & 0x00000010);
> +	{
> +		u32 enc =3D (data & 0x000003c0) >> 6;
> +		u8 depth =3D nvkm_disp_pixel_depth(enc);
> +
> +		state->or.depth =3D enc =3D=3D 0 ? 18 : (enc =3D=3D 4 ? 0 :
> depth);
> +		state->or.depth_valid =3D enc !=3D 0;
> =C2=A0	}
> =C2=A0}
> =C2=A0
> =C2=A0static const struct nvkm_head_func
> =C2=A0gf119_head =3D {
> +	.timing =3D gf119_head_timing,
> =C2=A0	.state =3D gf119_head_state,
> =C2=A0	.rgpos =3D nv50_head_rgpos,
> =C2=A0	.rgclk =3D gf119_head_rgclk,
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> index 0608266188d3ea..023d5fa459559a 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/gv100.c
> @@ -264,7 +264,7 @@ gv100_head_rgpos(struct nvkm_head *head, u16
> *hline, u16 *vline)
> =C2=A0}
> =C2=A0
> =C2=A0void
> -gv100_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +gv100_head_timing(struct nvkm_head *head, struct nvkm_head_state
> *state)
> =C2=A0{
> =C2=A0	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> =C2=A0	const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id *
> 0x400;
> @@ -282,22 +282,42 @@ gv100_head_state(struct nvkm_head *head, struct
> nvkm_head_state *state)
> =C2=A0	data =3D nvkm_rd32(device, 0x682070 + hoff);
> =C2=A0	state->vblanks =3D (data & 0xffff0000) >> 16;
> =C2=A0	state->hblanks =3D (data & 0x0000ffff);
> -	state->hz =3D nvkm_rd32(device, 0x68200c + hoff);
> +}
> +
> +void
> +gv100_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +{
> +	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> +	const u32 hoff =3D (state =3D=3D &head->arm) * 0x8000 + head->id *
> 0x400;
> +	u32 data;
> +
> +	gv100_head_timing(head, state);
> +	state->interlaced =3D (nvkm_rd32(device, 0x682008 + hoff) &
> 0x3) =3D=3D 1;
> +	data =3D nvkm_rd32(device, 0x68200c + hoff);
> +	{
> +		u64 hz =3D data & 0x7fffffff;
> +
> +		if (data & BIT(31))
> +			hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +		state->hz =3D hz;
> +	}
> =C2=A0
> =C2=A0	data =3D nvkm_rd32(device, 0x682004 + hoff);
> -	switch ((data & 0x000000f0) >> 4) {
> -	case 5: state->or.depth =3D 30; break;
> -	case 4: state->or.depth =3D 24; break;
> -	case 1: state->or.depth =3D 18; break;
> -	default:
> -		state->or.depth =3D 18;
> -		WARN_ON(1);
> -		break;
> +	state->or.sync_valid =3D true;
> +	state->or.nhsync =3D !!(data & 0x00000004);
> +	state->or.nvsync =3D !!(data & 0x00000008);
> +	{
> +		u32 enc =3D (data & 0x000000f0) >> 4;
> +		u8 depth =3D enc <=3D 8 ? nvkm_disp_pixel_depth(enc + 1)
> : 0;
> +
> +		state->or.depth =3D enc =3D=3D 3 ? 0 : depth;
> +		state->or.depth_valid =3D true;
> =C2=A0	}
> =C2=A0}
> =C2=A0
> =C2=A0static const struct nvkm_head_func
> =C2=A0gv100_head =3D {
> +	.timing =3D gv100_head_timing,
> =C2=A0	.state =3D gv100_head_state,
> =C2=A0	.rgpos =3D gv100_head_rgpos,
> =C2=A0	.rgclk =3D gf119_head_rgclk,
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> index 5976498da90947..a846931e5436da 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/head.h
> @@ -20,11 +20,18 @@ struct nvkm_head {
> =C2=A0		u16 vsynce;
> =C2=A0		u16 vblanke;
> =C2=A0		u16 vblanks;
> -		u32 hz;
> +		u64 hz;
> +		bool interlaced;
> =C2=A0
> -		/* Prior to GF119, these are set by the OR. */
> +		/* Prior to GF119, these are set by the OR and are
> not read
> +		 * back by head->func->state(); they are left
> zeroed.
> +		 */
> =C2=A0		struct {
> =C2=A0			u8 depth;
> +			bool depth_valid;
> +			bool sync_valid;
> +			bool nhsync;
> +			bool nvsync;
> =C2=A0		} or;
> =C2=A0	} arm, asy;
> =C2=A0
> @@ -36,6 +43,7 @@ void nvkm_head_del(struct nvkm_head **);
> =C2=A0struct nvkm_head *nvkm_head_find(struct nvkm_disp *, int id);
> =C2=A0
> =C2=A0struct nvkm_head_func {
> +	void (*timing)(struct nvkm_head *head, struct
> nvkm_head_state *state);
> =C2=A0	void (*state)(struct nvkm_head *, struct nvkm_head_state *);
> =C2=A0	void (*rgpos)(struct nvkm_head *, u16 *hline, u16 *vline);
> =C2=A0	void (*rgclk)(struct nvkm_head *, int div);
> @@ -43,6 +51,56 @@ struct nvkm_head_func {
> =C2=A0	void (*vblank_put)(struct nvkm_head *);
> =C2=A0};
> =C2=A0
> +/* The pixel clock MODE field selects CLK_25 (0), CLK_28 (1) or
> CLK_CUSTOM (2).
> + * The fixed VGA presets make the FREQUENCY field meaningless.=C2=A0 A
> head without
> + * a raster (htotal or vtotal of zero) is inactive, so report 0 Hz
> for it
> + * rather than a preset, as nv50_disp_super_2_1() relies on that.
> + * Must be called after htotal and vtotal have been read into
> @state.
> + * @custom_hz is the decoded FREQUENCY field, used for CLK_CUSTOM.
> + */
> +static inline u64
> +nvkm_head_clk_hz(const struct nvkm_head_state *state, u32 mode, u64
> custom_hz)
> +{
> +	const bool active =3D state->htotal && state->vtotal;
> +
> +	switch (mode) {
> +	case 0:
> +		return active ? 25175000 : 0;
> +	case 1:
> +		return active ? 28322000 : 0;
> +	default:
> +		return custom_hz;
> +	}
> +}
> +
> +static inline u8
> +nvkm_disp_pixel_depth(u32 enc)
> +{
> +	static const u8 depths[] =3D {
> +		[1] =3D 16,
> +		[2] =3D 18,
> +		[3] =3D 20,
> +		[4] =3D 24,
> +		[5] =3D 24,
> +		[6] =3D 30,
> +		[7] =3D 32,
> +		[8] =3D 36,
> +		[9] =3D 48,
> +	};
> +
> +	return enc < ARRAY_SIZE(depths) ? depths[enc] : 0;
> +}
> +
> +static inline void
> +nvkm_ior_state_depth(u32 ctrl, u8 *depth_out, bool *valid_out)
> +{
> +	u32 enc =3D (ctrl & 0x000f0000) >> 16;
> +	u8 depth =3D nvkm_disp_pixel_depth(enc);
> +
> +	*depth_out =3D enc =3D=3D 4 ? 0 : depth;
> +	*valid_out =3D !!depth || enc > 9;
> +}
> +
> =C2=A0int nv50_head_cnt(struct nvkm_disp *, unsigned long *);
> =C2=A0int nv50_head_new(struct nvkm_disp *, int id);
> =C2=A0void nv50_head_rgpos(struct nvkm_head *, u16 *, u16 *);
> @@ -53,6 +111,7 @@ void gf119_head_rgclk(struct nvkm_head *, int);
> =C2=A0
> =C2=A0int gv100_head_cnt(struct nvkm_disp *, unsigned long *);
> =C2=A0int gv100_head_new(struct nvkm_disp *, int id);
> +void gv100_head_timing(struct nvkm_head *head, struct
> nvkm_head_state *state);
> =C2=A0void gv100_head_state(struct nvkm_head *head, struct nvkm_head_stat=
e
> *state);
> =C2=A0void gv100_head_rgpos(struct nvkm_head *head, u16 *hline, u16
> *vline);
> =C2=A0
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> index 5d682a774f2dd3..300c29e1568b0b 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/ior.h
> @@ -33,6 +33,11 @@ struct nvkm_ior {
> =C2=A0		} proto:3;
> =C2=A0		unsigned link:2;
> =C2=A0		unsigned head:8;
> +		bool sync_valid:1;
> +		bool nhsync:1;
> +		bool nvsync:1;
> +		bool depth_valid:1;
> +		u8 depth;
> =C2=A0	} arm, asy;
> =C2=A0
> =C2=A0	/* Armed DP state. */
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> index 03a5f88a4b993c..9ab707c9979c9a 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/nv50.c
> @@ -101,15 +101,15 @@ nv50_pior_depth(struct nvkm_ior *ior, struct
> nvkm_ior_state *state, u32 ctrl)
> =C2=A0
> =C2=A0		if (!WARN_ON(!head)) {
> =C2=A0			struct nvkm_head_state *state =3D &head->asy;
> -			switch ((ctrl & 0x000f0000) >> 16) {
> -			case 6: state->or.depth =3D 30; break;
> -			case 5: state->or.depth =3D 24; break;
> -			case 2: state->or.depth =3D 18; break;
> -			case 0: state->or.depth =3D 18; break; /*XXX*/
> -			default:
> +			u8 depth =3D nvkm_disp_pixel_depth((ctrl &
> 0x000f0000) >> 16);
> +
> +			if (depth) {
> +				state->or.depth =3D depth;
> +			} else if ((ctrl & 0x000f0000) =3D=3D 0) {
> +				state->or.depth =3D 18; /*XXX*/
> +			} else {
> =C2=A0				state->or.depth =3D 18;
> =C2=A0				WARN_ON(1);
> -				break;
> =C2=A0			}
> =C2=A0		}
> =C2=A0	}
> @@ -132,6 +132,17 @@ nv50_pior_state(struct nvkm_ior *pior, struct
> nvkm_ior_state *state)
> =C2=A0	}
> =C2=A0
> =C2=A0	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
> +	{
> +		u8 depth;
> +		bool valid;
> +
> +		nvkm_ior_state_depth(ctrl, &depth, &valid);
> +		state->depth =3D depth;
> +		state->depth_valid =3D valid;
> +	}
> =C2=A0	nv50_pior_depth(pior, state, ctrl);
> =C2=A0}
> =C2=A0
> @@ -246,6 +257,17 @@ nv50_sor_state(struct nvkm_ior *sor, struct
> nvkm_ior_state *state)
> =C2=A0	}
> =C2=A0
> =C2=A0	state->head =3D ctrl & 0x00000003;
> +	state->sync_valid =3D true;
> +	state->nhsync =3D !!(ctrl & BIT(12));
> +	state->nvsync =3D !!(ctrl & BIT(13));
> +	{
> +		u8 depth;
> +		bool valid;
> +
> +		nvkm_ior_state_depth(ctrl, &depth, &valid);
> +		state->depth =3D depth;
> +		state->depth_valid =3D valid;
> +	}
> =C2=A0}
> =C2=A0
> =C2=A0static const struct nvkm_ior_func
> @@ -342,6 +364,13 @@ nv50_dac_state(struct nvkm_ior *dac, struct
> nvkm_ior_state *state)
> =C2=A0	}
> =C2=A0
> =C2=A0	state->head =3D ctrl & 0x00000003;
> +	{
> +		u32 pol =3D nvkm_rd32(device, 0x610bdc + coff);
> +
> +		state->sync_valid =3D true;
> +		state->nhsync =3D !!(pol & BIT(0));
> +		state->nvsync =3D !!(pol & BIT(1));
> +	}
> =C2=A0}
> =C2=A0
> =C2=A0static const struct nvkm_ior_func
> @@ -403,7 +432,7 @@ nv50_head_rgpos(struct nvkm_head *head, u16
> *hline, u16 *vline)
> =C2=A0}
> =C2=A0
> =C2=A0static void
> -nv50_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +nv50_head_timing(struct nvkm_head *head, struct nvkm_head_state
> *state)
> =C2=A0{
> =C2=A0	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> =C2=A0	const u32 hoff =3D head->id * 0x540 + (state =3D=3D &head->arm) *
> 4;
> @@ -421,11 +450,29 @@ nv50_head_state(struct nvkm_head *head, struct
> nvkm_head_state *state)
> =C2=A0	data =3D nvkm_rd32(device, 0x610b00 + hoff);
> =C2=A0	state->vsynce =3D (data & 0xffff0000) >> 16;
> =C2=A0	state->hsynce =3D (data & 0x0000ffff);
> -	state->hz =3D (nvkm_rd32(device, 0x610ad0 + hoff) &
> 0x003fffff) * 1000;
> +}
> +
> +static void
> +nv50_head_state(struct nvkm_head *head, struct nvkm_head_state
> *state)
> +{
> +	struct nvkm_device *device =3D head->disp-
> >engine.subdev.device;
> +	const u32 hoff =3D head->id * 0x540 + (state =3D=3D &head->arm) *
> 4;
> +	u32 data;
> +	u64 hz;
> +
> +	nv50_head_timing(head, state);
> +	data =3D nvkm_rd32(device, 0x610a48 + hoff);
> +	state->interlaced =3D ((data >> 1) & 0x3) =3D=3D 1;
> +	data =3D nvkm_rd32(device, 0x610ad0 + hoff);
> +	hz =3D (u64)(data & 0x003fffff) * 1000;
> +	if (data & BIT(24))
> +		hz =3D DIV_ROUND_CLOSEST_ULL(hz * 1000, 1001);
> +	state->hz =3D nvkm_head_clk_hz(state, (data & 0x00c00000) >>
> 22, hz);
> =C2=A0}
> =C2=A0
> =C2=A0static const struct nvkm_head_func
> =C2=A0nv50_head =3D {
> +	.timing =3D nv50_head_timing,
> =C2=A0	.state =3D nv50_head_state,
> =C2=A0	.rgpos =3D nv50_head_rgpos,
> =C2=A0	.rgclk =3D nv50_head_rgclk,
> @@ -1146,7 +1193,7 @@ nv50_disp_super_3_0(struct nvkm_disp *disp,
> struct nvkm_head *head)
> =C2=A0		return;
> =C2=A0
> =C2=A0	/* Execute OnInt3 IED script. */
> -	nv50_disp_super_ied_on(head, ior, 1, head->asy.hz / 1000);
> +	nv50_disp_super_ied_on(head, ior, 1, div_u64(head->asy.hz,
> 1000));
> =C2=A0
> =C2=A0	/* OR-specific handling. */
> =C2=A0	if (ior->func->war_3)
> @@ -1157,7 +1204,7 @@ static void
> =C2=A0nv50_disp_super_2_2_dp(struct nvkm_head *head, struct nvkm_ior *ior=
)
> =C2=A0{
> =C2=A0	struct nvkm_subdev *subdev =3D &head->disp->engine.subdev;
> -	const u32=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 khz =3D head->asy.hz / 1000;
> +	const u32=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 khz =3D div_u64(head->asy.hz, 1=
000);
> =C2=A0	const u32 linkKBps =3D ior->dp.bw * 27000;
> =C2=A0	const u32=C2=A0=C2=A0 symbol =3D 100000;
> =C2=A0	int bestTU =3D 0, bestVTUi =3D 0, bestVTUf =3D 0, bestVTUa =3D 0;
> @@ -1166,6 +1213,9 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head,
> struct nvkm_ior *ior)
> =C2=A0	u32 best_diff =3D 64 * symbol;
> =C2=A0	u64 h, v;
> =C2=A0
> +	if (!ior->dp.nr || !ior->dp.bw)
> +		return;
> +
> =C2=A0	/* symbols/hblank - algorithm taken from comments in tegra
> driver */
> =C2=A0	h =3D head->asy.hblanke + head->asy.htotal - head->asy.hblanks
> - 7;
> =C2=A0	h =3D h * linkKBps;
> @@ -1262,7 +1312,7 @@ nv50_disp_super_2_2_dp(struct nvkm_head *head,
> struct nvkm_ior *ior)
> =C2=A0void
> =C2=A0nv50_disp_super_2_2(struct nvkm_disp *disp, struct nvkm_head *head)
> =C2=A0{
> -	const u32 khz =3D head->asy.hz / 1000;
> +	const u32 khz =3D div_u64(head->asy.hz, 1000);
> =C2=A0	struct nvkm_outp *outp;
> =C2=A0	struct nvkm_ior *ior;
> =C2=A0
> @@ -1299,6 +1349,9 @@ nv50_disp_super_2_2(struct nvkm_disp *disp,
> struct nvkm_head *head)
> =C2=A0		nv50_disp_super_2_2_dp(head, ior);
> =C2=A0
> =C2=A0	/* OR-specific handling. */
> +	if (ior->type =3D=3D SOR && ior->asy.proto =3D=3D TMDS &&
> +	=C2=A0=C2=A0=C2=A0 ior->asy.link !=3D 3 && ior->func->hdmi && ior->func=
-
> >hdmi->scdc)
> +		ior->tmds.high_speed =3D khz > 340000;
> =C2=A0	ior->func->clock(ior);
> =C2=A0	if (ior->func->war_2)
> =C2=A0		ior->func->war_2(ior);
> @@ -1308,7 +1361,7 @@ void
> =C2=A0nv50_disp_super_2_1(struct nvkm_disp *disp, struct nvkm_head *head)
> =C2=A0{
> =C2=A0	struct nvkm_devinit *devinit =3D disp->engine.subdev.device-
> >devinit;
> -	const u32 khz =3D head->asy.hz / 1000;
> +	const u32 khz =3D div_u64(head->asy.hz, 1000);
> =C2=A0	HEAD_DBG(head, "supervisor 2.1 - %d khz", khz);
> =C2=A0	if (khz)
> =C2=A0		nvkm_devinit_pll_set(devinit, PLL_VPLL0 + head->id,
> khz);
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> index 5360b4e223af8a..bcd546f3d7bfb6 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.c
> @@ -288,7 +288,7 @@ nvkm_outp_acquire(struct nvkm_outp *outp, bool
> hda)
> =C2=A0}
> =C2=A0
> =C2=A0struct nvkm_ior *
> -nvkm_outp_inherit(struct nvkm_outp *outp)
> +nvkm_outp_inherit(struct nvkm_outp *outp, bool acquire)
> =C2=A0{
> =C2=A0	struct nvkm_disp *disp =3D outp->disp;
> =C2=A0	struct nvkm_ior *ior;
> @@ -334,7 +334,7 @@ nvkm_outp_init(struct nvkm_outp *outp)
> =C2=A0
> =C2=A0	/* Find any OR from the class that is able to support this
> device. */
> =C2=A0	proto =3D nvkm_outp_xlat(outp, &type);
> -	ior =3D outp->func->inherit(outp);
> +	ior =3D outp->func->inherit(outp, true);
> =C2=A0	if (!ior)
> =C2=A0		return;
> =C2=A0
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> index ebd2f499b4b1db..46b5dae3373a3e 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/outp.h
> @@ -78,7 +78,7 @@ void nvkm_outp_fini(struct nvkm_outp *);
> =C2=A0
> =C2=A0int nvkm_outp_detect(struct nvkm_outp *);
> =C2=A0
> -struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *);
> +struct nvkm_ior *nvkm_outp_inherit(struct nvkm_outp *, bool
> acquire);
> =C2=A0int nvkm_outp_acquire(struct nvkm_outp *, bool hda);
> =C2=A0int nvkm_outp_acquire_or(struct nvkm_outp *, u8 user, bool hda);
> =C2=A0int nvkm_outp_acquire_ior(struct nvkm_outp *, u8 user, struct
> nvkm_ior *);
> @@ -96,7 +96,7 @@ struct nvkm_outp_func {
> =C2=A0	int (*detect)(struct nvkm_outp *);
> =C2=A0	int (*edid_get)(struct nvkm_outp *, u8 *data, u16 *size);
> =C2=A0
> -	struct nvkm_ior *(*inherit)(struct nvkm_outp *);
> +	struct nvkm_ior *(*inherit)(struct nvkm_outp *, bool
> acquire);
> =C2=A0	int (*acquire)(struct nvkm_outp *, bool hda);
> =C2=A0	void (*release)(struct nvkm_outp *);
> =C2=A0
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> index f6c163072ff666..a661b18088a61f 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/tu102.c
> @@ -142,6 +142,7 @@ tu102_head_vblank_get(struct nvkm_head *head)
> =C2=A0
> =C2=A0const struct nvkm_head_func
> =C2=A0tu102_gsp_head =3D {
> +	.timing =3D gv100_head_timing,
> =C2=A0	.state =3D gv100_head_state,
> =C2=A0	.rgpos =3D gv100_head_rgpos,
> =C2=A0	.vblank_get =3D tu102_head_vblank_get,
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> index f072cec1604028..5d19f841715ac9 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uhead.c
> @@ -50,7 +50,10 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head,
> void *argv, u32 argc)
> =C2=A0	if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> =C2=A0		return -ENOSYS;
> =C2=A0
> -	head->func->state(head, &head->arm);
> +	if (head->func->timing)
> +		head->func->timing(head, &head->arm);
> +	else
> +		head->func->state(head, &head->arm);
> =C2=A0	args->v0.vtotal=C2=A0 =3D head->arm.vtotal;
> =C2=A0	args->v0.vblanks =3D head->arm.vblanks;
> =C2=A0	args->v0.vblanke =3D head->arm.vblanke;
> @@ -71,6 +74,36 @@ nvkm_uhead_mthd_scanoutpos(struct nvkm_head *head,
> void *argv, u32 argc)
> =C2=A0	return 0;
> =C2=A0}
> =C2=A0
> +static int
> +nvkm_uhead_mthd_state(struct nvkm_head *head, void *argv, u32 argc)
> +{
> +	union nvif_head_state_args *args =3D argv;
> +
> +	if (argc !=3D sizeof(args->v0) || args->v0.version !=3D 0)
> +		return -ENOSYS;
> +
> +	if (!head->func->state)
> +		return -EOPNOTSUPP;
> +
> +	head->func->state(head, &head->arm);
> +	args->v0.hz=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D head->arm.hz;
> +	args->v0.htotal=C2=A0 =3D head->arm.htotal;
> +	args->v0.hsynce=C2=A0 =3D head->arm.hsynce;
> +	args->v0.hblanke =3D head->arm.hblanke;
> +	args->v0.hblanks =3D head->arm.hblanks;
> +	args->v0.vtotal=C2=A0 =3D head->arm.vtotal;
> +	args->v0.vsynce=C2=A0 =3D head->arm.vsynce;
> +	args->v0.vblanke =3D head->arm.vblanke;
> +	args->v0.vblanks =3D head->arm.vblanks;
> +	args->v0.interlaced =3D head->arm.interlaced;
> +	args->v0.sync_valid =3D head->arm.or.sync_valid;
> +	args->v0.nhsync =3D head->arm.or.nhsync;
> +	args->v0.nvsync =3D head->arm.or.nvsync;
> +	args->v0.depth =3D head->arm.or.depth_valid ? head-
> >arm.or.depth : 0;
> +	args->v0.depth_valid =3D head->arm.or.depth_valid;
> +	return 0;
> +}
> +
> =C2=A0static int
> =C2=A0nvkm_uhead_mthd(struct nvkm_object *object, u32 mthd, void *argv,
> u32 argc)
> =C2=A0{
> @@ -78,6 +111,7 @@ nvkm_uhead_mthd(struct nvkm_object *object, u32
> mthd, void *argv, u32 argc)
> =C2=A0
> =C2=A0	switch (mthd) {
> =C2=A0	case NVIF_HEAD_V0_SCANOUTPOS: return
> nvkm_uhead_mthd_scanoutpos(head, argv, argc);
> +	case NVIF_HEAD_V0_STATE:=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return
> nvkm_uhead_mthd_state(head, argv, argc);
> =C2=A0	default:
> =C2=A0		return -EINVAL;
> =C2=A0	}
> diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> index 9887b3898505b0..1ffc6be0b12158 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/engine/disp/uoutp.c
> @@ -383,7 +383,7 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp,
> void *argv, u32 argc)
> =C2=A0		return -ENOSYS;
> =C2=A0
> =C2=A0	/* Ensure an ior is hooked up to this outp already */
> -	ior =3D outp->func->inherit(outp);
> +	ior =3D outp->func->inherit(outp, !args->v0.peek);
> =C2=A0	if (!ior || !ior->arm.head)
> =C2=A0		return -ENODEV;
> =C2=A0
> @@ -423,14 +423,24 @@ nvkm_uoutp_mthd_inherit(struct nvkm_outp *outp,
> void *argv, u32 argc)
> =C2=A0		return -EBUSY;
> =C2=A0	}
> =C2=A0
> -	/* Mark the outp acquired by userspace now that we've
> confirmed it's already active */
> -	OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp->acquired,
> NVKM_OUTP_USER, ior);
> -	nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> +	if (!args->v0.peek) {
> +		/* Mark the outp acquired by userspace now that
> we've confirmed
> +		 * it's already active.
> +		 */
> +		OUTP_TRACE(outp, "inherit %02x |=3D %02x %p", outp-
> >acquired, NVKM_OUTP_USER, ior);
> +		nvkm_outp_acquire_ior(outp, NVKM_OUTP_USER, ior);
> +	}
> =C2=A0
> =C2=A0	args->v0.or =3D ior->id;
> =C2=A0	args->v0.link =3D ior->arm.link;
> =C2=A0	args->v0.head =3D ffs(ior->arm.head) - 1;
> =C2=A0	args->v0.proto =3D ior->arm.proto_evo;
> +	args->v0.sync_valid =3D ior->arm.sync_valid;
> +	args->v0.nhsync =3D ior->arm.nhsync;
> +	args->v0.nvsync =3D ior->arm.nvsync;
> +	args->v0.depth =3D ior->arm.depth;
> +	args->v0.depth_valid =3D ior->arm.depth_valid;
> +	args->v0.gsp =3D !!outp->disp->rm.client.gsp;
> =C2=A0
> =C2=A0	return ret;
> =C2=A0}
> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> index f5f22173fc2c12..bee1de05d8a472 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
> @@ -750,7 +750,7 @@ r535_disp_get_active(struct nvkm_disp *disp,
> unsigned head, u32 *displayid)
> =C2=A0}
> =C2=A0
> =C2=A0static struct nvkm_ior *
> -r535_outp_inherit(struct nvkm_outp *outp)
> +r535_outp_inherit(struct nvkm_outp *outp, bool acquire)
> =C2=A0{
> =C2=A0	struct nvkm_disp *disp =3D outp->disp;
> =C2=A0	struct nvkm_head *head;
> @@ -820,7 +820,8 @@ r535_outp_inherit(struct nvkm_outp *outp)
> =C2=A0
> =C2=A0			ior->arm.proto_evo =3D proto;
> =C2=A0			ior->arm.head =3D BIT(head->id);
> -			disp->rm.assigned_sors |=3D BIT(ior->id);
> +			if (acquire)
> +				disp->rm.assigned_sors |=3D BIT(ior-
> >id);
> =C2=A0			return ior;
> =C2=A0		}
> =C2=A0	}
