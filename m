Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD26606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d/PMk9ea
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CE14112FE5;
	Thu, 17 Dec 2026 12:45:38 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313B2112FE5
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 12:45:33 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id DA8AD43597;
 Thu, 17 Dec 2026 12:45:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8901F01565;
 Thu, 17 Dec 2026 12:45:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797511532;
 bh=UiwAR4U7qP91DhEmTfipWBrAUt9+XFNeBD/tDAGTXls=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=d/PMk9ea7BVyuBHTtno73zkHKmnwOAURAgfh+tliwCpa2Y2zcJvMMf2GSsUcKn4Zh
 n503OQ7xGSVxzoPAARwSIGTkKMgntznGiXeCiNpF7E2WHyasw+6YTVvQ1TwHwcZrrH
 kVCwfYwztktGvv1XT/sx+cTU/bVDlrWge2EHY2mJrjAQ5eEv+8hOElyLbNYMjvo1rO
 UwKadvJ0GGHzZrsfMxnKxi9fnwCrinLl4g7lL40F4qlzy0DOfRNZt0i9RthDjYQJZH
 1Yx3JyaIIEp9ci51ZqJ9/5kUAgdo+6PoufxUoRfeyblJjXYlgG7y3ONpol/TarazD2
 +EoxpVRCNdO6A==
Message-ID: <sashiko-outbox-275246@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] accel/ivpu: Add Quality of Service (QoS) support
To: "Dawid Osuchowski" <dawid.osuchowski@linux.intel.com>,
 dri-devel@lists.freedesktop.org
In-Reply-To: <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
 <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 12:45:32 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] accel/ivpu: ivpu_is_capable() misses JSM API 3.42 check for
  QoS
- [Medium] accel/ivpu: ivpu_cmdq_set_qos() races with device reset and
  recovery
- [Low] accel/ivpu: DRM_IVPU_CAP_CMDQ_SET_QOS skips UAPI capability ID 6
--

commit 5095a62946f838ecc0f4b6dbec4eadba50024c20
Author: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>

accel/ivpu: Add Quality of Service (QoS) support

This commit adds per-command-queue Quality of Service (QoS) level support
for NPU 60XX and newer, exposing DRM_IVPU_CAP_CMDQ_SET_QOS,
DRM_IVPU_PARAM_CMDQ_QOS, and a qos field in struct drm_ivpu_cmdq_create.

> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
> index 2c761a6aa6cad..30a3fcc70660f 100644
> --- a/drivers/accel/ivpu/ivpu_drv.c
> +++ b/drivers/accel/ivpu/ivpu_drv.c
> @@ -245,6 +245,8 @@ bool ivpu_is_capable(struct ivpu_device *vdev, u32 ca=
pability)
>  	case DRM_IVPU_CAP_MANAGE_CMDQ:
>  	case DRM_IVPU_CAP_CMDQ_SET_PRIORITY:
>  		return vdev->fw->sched_mode =3D=3D VPU_SCHEDULING_MODE_HW;
> +	case DRM_IVPU_CAP_CMDQ_SET_QOS:
> +		return ivpu_hw_ip_gen(vdev) >=3D IVPU_HW_IP_60XX;
>  	default:
>  		return false;
>  	}

[Severity: Medium]
Should DRM_IVPU_CAP_CMDQ_SET_QOS also check that the loaded firmware
implements JSM API 3.42 or newer?

This patch bumps VPU_JSM_API_VER_MINOR to 42 and repurposes reserved_1 in
struct vpu_ipc_msg_payload_hws_set_context_sched_properties as qos, while
ivpu_fw_parse() still accepts firmware down to JSM API 3.24 via
IVPU_FW_CHECK_API_COMPAT().

On NPU 60XX running older compatible firmware (3.24 through 3.41), the
driver advertises QoS support and sends non-zero values in what the
firmware expects to be zero padding.  That either causes the firmware to
reject VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES (breaking queue
registration or QoS updates) or silently ignores the level while
DRM_IVPU_PARAM_CMDQ_QOS reports it as active.

[ ... ]

> diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
> index 6942f17022bf4..a96f14ddbce6d 100644
> --- a/drivers/accel/ivpu/ivpu_job.c
> +++ b/drivers/accel/ivpu/ivpu_job.c

[ ... ]

> +int ivpu_cmdq_set_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64=
 qos)
> +{
> +	struct ivpu_device *vdev =3D file_priv->vdev;
> +	struct ivpu_cmdq *cmdq;
> +	u8 jsm_qos;
> +	int ret =3D 0;
> +
> +	ret =3D ivpu_cmdq_qos_args_check(vdev, cmdq_id, qos);
> +	if (ret)
> +		return ret;
> +
> +	ret =3D ivpu_rpm_get(vdev);
> +	if (ret < 0)
> +		return ret;
> +
> +	mutex_lock(&file_priv->lock);
> +
> +	cmdq =3D ivpu_cmdq_acquire(file_priv, cmdq_id);
> +	if (!cmdq || cmdq->is_legacy) {
> +		ret =3D -EINVAL;
> +		goto out;
> +	}
> +
> +	jsm_qos =3D ivpu_job_to_jsm_qos(qos);
> +	if (cmdq->qos =3D=3D jsm_qos)
> +		goto out;
> +
> +	if (cmdq->db_id) {
> +		ret =3D ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx=
.id, cmdq_id,
> +								cmdq->priority, jsm_qos);
> +		if (ret)
> +			goto out;
> +	}
> +
> +	cmdq->qos =3D jsm_qos;
> +
> +out:
> +	mutex_unlock(&file_priv->lock);
> +	ivpu_rpm_put(vdev);
> +	return ret;
> +}

[Severity: Medium]
Can ivpu_cmdq_set_qos() race with device reset or recovery?

Unlike ivpu_submit() and ivpu_context_abort_work_fn(), ivpu_cmdq_set_qos()
does not hold down_read(&vdev->pm->reset_lock) around ivpu_rpm_get() and
the JSM call.  If the device was RPM_SUSPENDED when ivpu_pm_reset_begin()
called pm_runtime_disable(), dev->power.last_status stays RPM_SUSPENDED
even after pm_runtime_set_active() runs in ivpu_pm_reset_complete():

CPU0 (reset/recovery)             CPU1 (DRM_IVPU_PARAM_CMDQ_QOS)
ivpu_pm_reset_begin()
  pm_runtime_disable()
    last_status =3D RPM_SUSPENDED
  down_write(&reset_lock)
...
ivpu_pm_reset_complete()
  ivpu_resume()
  pm_runtime_set_active()
    runtime_status =3D RPM_ACTIVE
  up_write(&reset_lock)
                                  ivpu_cmdq_set_qos()
                                    ivpu_rpm_get()
                                      pm_runtime_resume_and_get()
                                        -> -EACCES (disable_depth > 0)
                                      pm_runtime_set_suspended()
                                        <-- corrupts runtime_status
  pm_runtime_enable()

Because ivpu_rpm_get() unconditionally calls pm_runtime_set_suspended() on
error, this overwrites runtime_status back to RPM_SUSPENDED while the NPU
is powered on and booted, breaking autosuspend and causing the next resume
to invoke ivpu_resume() on an already-booted device.

If the device was RPM_ACTIVE at pm_runtime_disable(), rpm_resume() returns
1 while disable_depth > 0, allowing ivpu_cmdq_set_qos() to send
VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES mid-reset and fail spuriously
instead of waiting for reset completion.

[ ... ]

> diff --git a/include/uapi/drm/ivpu_accel.h b/include/uapi/drm/ivpu_accel.h
> index 9ce19d9c3131b..d1312a263fabc 100644
> --- a/include/uapi/drm/ivpu_accel.h
> +++ b/include/uapi/drm/ivpu_accel.h

[ ... ]

> @@ -150,6 +158,15 @@ extern "C" {
>   */
>  #define DRM_IVPU_CAP_CMDQ_SET_PRIORITY	5
> =20
> +/**
> + * DRM_IVPU_CAP_CMDQ_SET_QOS
> + *
> + * Driver supports DRM_IVPU_PARAM_CMDQ_QOS parameter to get/set command
> + * queue Quality of Service level.
> + * This allows changing command queue Quality of Service level after cre=
ation.
> + */
> +#define DRM_IVPU_CAP_CMDQ_SET_QOS	7
> +

[Severity: Low]
Should DRM_IVPU_CAP_CMDQ_SET_QOS be 6 instead of 7?

All existing DRM_IVPU_CAP_* values are numbered sequentially from 1 to 5,
and nothing defines or reserves ID 6.  Leaving an undocumented gap in the
permanent UAPI capability namespace risks an ABI collision if ID 6 is later
assigned differently upstream and downstream; if ID 6 is intentionally
skipped, documenting that reservation here would avoid confusion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217122204.3062=
905-1-dawid.osuchowski@linux.intel.com?part=3D3
