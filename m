Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD9B606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 21:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ltqb3U3T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B85CC10EBD7;
	Wed,  9 Dec 2026 21:11:03 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FB7F10EBD7
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 21:10:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 39CAE61503;
 Wed,  9 Dec 2026 21:10:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B003F1F00A04;
 Wed,  9 Dec 2026 21:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796850655;
 bh=1CiWmCrWrNMoqUtnnl+TrHiRVRESXlmhjGvI1bwq5pg=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=Ltqb3U3TRL+rnVzWh7MFdXCbb8uIeAABuGh0RcL8HFFwycOAlCtRFCD4Nd+1P73RK
 QM3Ju2BXxbm0WK3wY6BEknH+afV6hhrnEjauQk++xARnOBktNkTIKQd0RRX/SQkzhY
 bH8bY3/QJ2lPft8pb4gdlk890gvMmInK2a70PhaMByKnZ3EUP5uSaKydzzsm1q9KaP
 g+sBUsRMxn/BJlZkujMCUVTdQgKYTl27h5/hd26/vwfrcSWs3BGBkdygeiLgdV+o0b
 SFhpfeTD7rMsHNe3SDWkr+0PhSA3zeke/fVhsONBOScm9HhDwne+id+KhixxfHCKpJ
 vd4WnQdiena8A==
Date: Wed, 9 Dec 2026 15:10:53 -0600
From: Rob Herring <robh@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 15/19] accel: ethosu: Validate resize operations
Message-ID: <20261209211053.GA677964-robh@kernel.org>
References: <20261120-ethosu-fixes-v5-0-52d459acdb84@kernel.org>
 <20261120-ethosu-fixes-v5-15-52d459acdb84@kernel.org>
 <CAPsqS2TKu+m+0tzJmA-z_3oLsVMJeGZzy_=-fNLzW3YJrGe_xg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAPsqS2TKu+m+0tzJmA-z_3oLsVMJeGZzy_=-fNLzW3YJrGe_xg@mail.gmail.com>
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

On Sat, Nov 28, 2026 at 01:32:10PM +0100, Tomeu Vizoso wrote:
> Hi Rob,
> 
> On Fri, Nov 20, 2026 at 3:58 PM Rob Herring (Arm) <robh@kernel.org> wrote:
> >
> > Resize input coordinates are controlled by the scale, offset, and step
> > registers. Require those values to be explicitly programmed and validate
> > their scale and step relationships before calculating feature-map bounds.
> >
> > KERNEL_WIDTH_M1 and KERNEL_HEIGHT_M1 specify the input dimensions for
> > resize, not a convolution footprint to add to each sampling coordinate.
> > Compute the final sampling position using the signed resize offset,
> > check it against the input dimensions, and include the upper sample
> > only for interpolation modes that use it.
> >
> > Pass zero-based maximum coordinates to feature-map validation, as for
> > other operations. Keep the block-step relationship based on the stored
> > M1 block dimensions, as required by the hardware.
> >
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> > ---
> > v5:
> >  - Use signed resize offsets and the programmed input dimensions.
> >  - Account for interpolation mode when including an upper sample.
> >  - Avoid adding input dimensions to the sampling footprint or converting
> >    the maximum coordinate to an element count.
> >  - Do not validate an accumulator input for resize as the accumulator is
> >    never used for resize.
> >
> > v3:
> >  - Fix width and height calculations to account for kernel size reported
> >    by sashiko
> >
> > v2:
> >  - new patch
> > ---
> >  drivers/accel/ethosu/ethosu_device.h |   8 ++
> >  drivers/accel/ethosu/ethosu_gem.c    | 161 ++++++++++++++++++++++++++++++++++-
> >  2 files changed, 168 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/accel/ethosu/ethosu_device.h b/drivers/accel/ethosu/ethosu_device.h
> > index 368daac25acc..6aa7f035f32c 100644
> > --- a/drivers/accel/ethosu/ethosu_device.h
> > +++ b/drivers/accel/ethosu/ethosu_device.h
> ...
> > +
> > +static int calc_sizes_resize(struct drm_device *ddev,
> > +                            struct ethosu_validated_cmdstream_info *info,
> > +                            struct cmd_state *st, u16 mode)
> > +{
> > +       struct ethosu_device *edev = to_ethosu_device(ddev);
> > +       u32 ifm_width, ifm_height;
> > +       u64 len;
> > +       int ret;
> > +
> > +       if (!cmd_state_reg_is_set(st, NPU_SET_KERNEL_WIDTH_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_KERNEL_HEIGHT_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_WIDTH_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_OFM_BLK_HEIGHT_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_SCALE_N_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_SCALE_N_M1) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X_OFFSET) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y_OFFSET) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_X) ||
> > +           !cmd_state_reg_is_set(st, NPU_SET_RESIZE_Y))
> > +               return -EINVAL;
> > +
> > +       ret = resize_axis_size(st, 0, st->ofm.width, st->ofm_blk_width,
> > +                              st->ifm.width, mode, &ifm_width);
> > +       if (ret)
> > +               return ret;
> > +       ret = resize_axis_size(st, 1, st->ofm.height[2], st->ofm_blk_height,
> > +                              st->ifm.height[2], mode, &ifm_height);
> > +       if (ret)
> > +               return ret;
> > +
> > +       ret = feat_matrix_size(edev, info, st, &st->ifm, FEAT_MATRIX_IFM,
> > +                              ifm_width, ifm_height, st->ifm.depth, false, &len);
> 
> If I'm not mistaken, st->ifm.depth contains IFM_DEPTH_M1, but the
> pseudocode in the U85 TRM at 3.10.11 shows the hardware using the
> depth in OFM_DEPTH_M1 instead. Can you please check?
> 
> The same problem seems to happen for depthwise (3.10.3) and for
> pooling other than
> reduce_sum (3.10.10).

Yes. In fact, we should only require IFM_DEPTH_M1 set for conv and 
pooling reduce_sum.

Given it worked, that also probably means mesa is needlessly setting it 
in some cases...

Rob
