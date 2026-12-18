Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A57D606A336
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BPdwI9D+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADF7710E059;
	Fri, 18 Dec 2026 17:19:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C41110E4C9
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797614340; x=1829150340;
 h=message-id:date:mime-version:subject:to:references:from:
 in-reply-to:content-transfer-encoding;
 bh=gS4lFaOwWVp5ZAJ0oGn0r4Fvi4tfHoNSILK0ohY1YgA=;
 b=BPdwI9D+ZX5cONS13i73/GTj749q6By2J9fRwBPakZ8zHp+n2HkRkDD4
 EITygAeyFM3P07tSh2HvRzSMAqQ+i6MB/QacGBGiqTnP9BeYjGsAg5Ood
 L4FLU4Djj/Yqxpn9ADN7rHgJyGi81mTSuyQ0JvIFpkbzoitXPqwPs21la
 4q6UGWkWp48OEWFXppyUNqx4yFQ1UPUI5hLqKLDT5glyPBilcZ56F4sJh
 b1Yl5pWYog0CGW5bHPy2Cr0m6BOQGIoSxSJowCycwuDwKF1zrqiyLOCBH
 16+rCYUL9oxeBnYOcIh2zYp8y6EmaFTm5+c/cqXaFbGFs9bj2Jz7GL3eZ w==;
X-CSE-ConnectionGUID: 1xmDWt8CRu2LLLw5xGrmAw==
X-CSE-MsgGUID: A8z70FzCTGOwyYSKGwte6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6661364"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6661364"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:19:00 -0800
X-CSE-ConnectionGUID: NO1ntKm3TWeng5wvzK/NBA==
X-CSE-MsgGUID: yB7SaX+WQgSWY8LVkj6UWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="19718830"
Received: from soc-5cg4396xfb.clients.intel.com (HELO [10.102.88.217])
 ([10.102.88.217])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:18:59 -0800
Message-ID: <9992dc81-25a2-4d3f-b624-e37527c7bf5c@linux.intel.com>
Date: Fri, 18 Dec 2026 18:18:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] accel/ivpu: Add Quality of Service (QoS) support
To: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org
References: <20261217122204.3062905-1-dawid.osuchowski@linux.intel.com>
 <20261217122204.3062905-4-dawid.osuchowski@linux.intel.com>
 <sashiko-outbox-275246@kernel.org>
Content-Language: en-US
From: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173, 80-298
 Gdansk - KRS 101882 - NIP 957-07-52-316
In-Reply-To: <sashiko-outbox-275246@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-11.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-17 1:45 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] accel/ivpu: ivpu_is_capable() misses JSM API 3.42 check for
>    QoS

Not a realistic concern.

> - [Medium] accel/ivpu: ivpu_cmdq_set_qos() races with device reset and
>    recovery

Will review and improve for v2 if feasible.

> - [Low] accel/ivpu: DRM_IVPU_CAP_CMDQ_SET_QOS skips UAPI capability ID 6

This is an explicit choice.

> --
> 
> commit 5095a62946f838ecc0f4b6dbec4eadba50024c20
> Author: Dawid Osuchowski <dawid.osuchowski@linux.intel.com>
> 
> accel/ivpu: Add Quality of Service (QoS) support
> 
> This commit adds per-command-queue Quality of Service (QoS) level support
> for NPU 60XX and newer, exposing DRM_IVPU_CAP_CMDQ_SET_QOS,
> DRM_IVPU_PARAM_CMDQ_QOS, and a qos field in struct drm_ivpu_cmdq_create.
> 
>> diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
>> index 2c761a6aa6cad..30a3fcc70660f 100644
>> --- a/drivers/accel/ivpu/ivpu_drv.c
>> +++ b/drivers/accel/ivpu/ivpu_drv.c
>> @@ -245,6 +245,8 @@ bool ivpu_is_capable(struct ivpu_device *vdev, u32 capability)
>>   	case DRM_IVPU_CAP_MANAGE_CMDQ:
>>   	case DRM_IVPU_CAP_CMDQ_SET_PRIORITY:
>>   		return vdev->fw->sched_mode == VPU_SCHEDULING_MODE_HW;
>> +	case DRM_IVPU_CAP_CMDQ_SET_QOS:
>> +		return ivpu_hw_ip_gen(vdev) >= IVPU_HW_IP_60XX;
>>   	default:
>>   		return false;
>>   	}
> 
> [Severity: Medium]
> Should DRM_IVPU_CAP_CMDQ_SET_QOS also check that the loaded firmware
> implements JSM API 3.42 or newer?
> 
> This patch bumps VPU_JSM_API_VER_MINOR to 42 and repurposes reserved_1 in
> struct vpu_ipc_msg_payload_hws_set_context_sched_properties as qos, while
> ivpu_fw_parse() still accepts firmware down to JSM API 3.24 via
> IVPU_FW_CHECK_API_COMPAT().
> 
> On NPU 60XX running older compatible firmware (3.24 through 3.41), the
> driver advertises QoS support and sends non-zero values in what the
> firmware expects to be zero padding.  That either causes the firmware to
> reject VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES (breaking queue
> registration or QoS updates) or silently ignores the level while
> DRM_IVPU_PARAM_CMDQ_QOS reports it as active.

Not a concern, NPU 60XX will ship with 3.42 JSM API version minimum.

> 
> [ ... ]
> 
>> diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
>> index 6942f17022bf4..a96f14ddbce6d 100644
>> --- a/drivers/accel/ivpu/ivpu_job.c
>> +++ b/drivers/accel/ivpu/ivpu_job.c
> 
> [ ... ]
> 
>> +int ivpu_cmdq_set_qos(struct ivpu_file_priv *file_priv, u32 cmdq_id, u64 qos)
>> +{
>> +	struct ivpu_device *vdev = file_priv->vdev;
>> +	struct ivpu_cmdq *cmdq;
>> +	u8 jsm_qos;
>> +	int ret = 0;
>> +
>> +	ret = ivpu_cmdq_qos_args_check(vdev, cmdq_id, qos);
>> +	if (ret)
>> +		return ret;
>> +
>> +	ret = ivpu_rpm_get(vdev);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	mutex_lock(&file_priv->lock);
>> +
>> +	cmdq = ivpu_cmdq_acquire(file_priv, cmdq_id);
>> +	if (!cmdq || cmdq->is_legacy) {
>> +		ret = -EINVAL;
>> +		goto out;
>> +	}
>> +
>> +	jsm_qos = ivpu_job_to_jsm_qos(qos);
>> +	if (cmdq->qos == jsm_qos)
>> +		goto out;
>> +
>> +	if (cmdq->db_id) {
>> +		ret = ivpu_jsm_hws_set_context_sched_properties(vdev, file_priv->ctx.id, cmdq_id,
>> +								cmdq->priority, jsm_qos);
>> +		if (ret)
>> +			goto out;
>> +	}
>> +
>> +	cmdq->qos = jsm_qos;
>> +
>> +out:
>> +	mutex_unlock(&file_priv->lock);
>> +	ivpu_rpm_put(vdev);
>> +	return ret;
>> +}
> 
> [Severity: Medium]
> Can ivpu_cmdq_set_qos() race with device reset or recovery?
> 
> Unlike ivpu_submit() and ivpu_context_abort_work_fn(), ivpu_cmdq_set_qos()
> does not hold down_read(&vdev->pm->reset_lock) around ivpu_rpm_get() and
> the JSM call.  If the device was RPM_SUSPENDED when ivpu_pm_reset_begin()
> called pm_runtime_disable(), dev->power.last_status stays RPM_SUSPENDED
> even after pm_runtime_set_active() runs in ivpu_pm_reset_complete():
> 
> CPU0 (reset/recovery)             CPU1 (DRM_IVPU_PARAM_CMDQ_QOS)
> ivpu_pm_reset_begin()
>    pm_runtime_disable()
>      last_status = RPM_SUSPENDED
>    down_write(&reset_lock)
> ...
> ivpu_pm_reset_complete()
>    ivpu_resume()
>    pm_runtime_set_active()
>      runtime_status = RPM_ACTIVE
>    up_write(&reset_lock)
>                                    ivpu_cmdq_set_qos()
>                                      ivpu_rpm_get()
>                                        pm_runtime_resume_and_get()
>                                          -> -EACCES (disable_depth > 0)
>                                        pm_runtime_set_suspended()
>                                          <-- corrupts runtime_status
>    pm_runtime_enable()
> 
> Because ivpu_rpm_get() unconditionally calls pm_runtime_set_suspended() on
> error, this overwrites runtime_status back to RPM_SUSPENDED while the NPU
> is powered on and booted, breaking autosuspend and causing the next resume
> to invoke ivpu_resume() on an already-booted device.
> 
> If the device was RPM_ACTIVE at pm_runtime_disable(), rpm_resume() returns
> 1 while disable_depth > 0, allowing ivpu_cmdq_set_qos() to send
> VPU_JSM_MSG_SET_CONTEXT_SCHED_PROPERTIES mid-reset and fail spuriously
> instead of waiting for reset completion.

I will investigate this for v2 in the new year.

> 
> [ ... ]
> 
>> diff --git a/include/uapi/drm/ivpu_accel.h b/include/uapi/drm/ivpu_accel.h
>> index 9ce19d9c3131b..d1312a263fabc 100644
>> --- a/include/uapi/drm/ivpu_accel.h
>> +++ b/include/uapi/drm/ivpu_accel.h
> 
> [ ... ]
> 
>> @@ -150,6 +158,15 @@ extern "C" {
>>    */
>>   #define DRM_IVPU_CAP_CMDQ_SET_PRIORITY	5
>>   
>> +/**
>> + * DRM_IVPU_CAP_CMDQ_SET_QOS
>> + *
>> + * Driver supports DRM_IVPU_PARAM_CMDQ_QOS parameter to get/set command
>> + * queue Quality of Service level.
>> + * This allows changing command queue Quality of Service level after creation.
>> + */
>> +#define DRM_IVPU_CAP_CMDQ_SET_QOS	7
>> +
> 
> [Severity: Low]
> Should DRM_IVPU_CAP_CMDQ_SET_QOS be 6 instead of 7?
> 
> All existing DRM_IVPU_CAP_* values are numbered sequentially from 1 to 5,
> and nothing defines or reserves ID 6.  Leaving an undocumented gap in the
> permanent UAPI capability namespace risks an ABI collision if ID 6 is later
> assigned differently upstream and downstream; if ID 6 is intentionally
> skipped, documenting that reservation here would avoid confusion.
> 

This is an explicit choice.

--Dawid

