Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB13606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ebLbe9eq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC2AE10E0AA;
	Tue,  8 Dec 2026 07:50:03 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 74EF710E0AA
 for <dri-devel@lists.freedesktop.org>; Tue,  8 Dec 2026 07:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796716195;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=Lv7uSCVSSP/mNn7OTMFC+iuAjXxwG4tqwqNkIAedPcA=;
 b=ebLbe9eqZBBpC8r3mBCAyGqRYQzoH1Fb0m24SzLemvLbtJAiAt+P22MjWmwiLaJkF1ZM0i
 rVOIx14o4xn0mRSJxPIzeKViChJC28usqmDcaOwSEtGl2zZGXhdOlxkPsk6uZ07jM8iQHh
 m9DCoNjvCeKd1Oz40F0t0LW9TczCJBg=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-516-p20w5S1HOMajP9JMzkzACA-1; Tue, 8 Dec 2026 07:49:53 +0000
X-MC-Unique: p20w5S1HOMajP9JMzkzACA-1
X-Mimecast-MFC-AGG-ID: p20w5S1HOMajP9JMzkzACA_1796716193
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4c42d1a8d38so2633954f8f.3
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 23:49:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796716192; x=1797320992;
 h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Lv7uSCVSSP/mNn7OTMFC+iuAjXxwG4tqwqNkIAedPcA=;
 b=jMKTA0+gudINgan4AVy8gvL881nUIQR4E0sz5OyQzbnAfbVUJ/Klo6yQOyScouMV9V
 A1hXQUQtK1Wz+Ua3TZgKY6qkqhNW+82EfM9qTv+bBrRoZk4dAIHA/EfBdCFEUerjI8Op
 bNnMrsvuC/8cxB7zGaT2bcneu1SswwwD1FnXJjSO+Qq8EyNOlWnHtX/yAeuTnne32MTR
 CLkdXOmxYZ+Z5zrslt7rnHQeFBlAgaZ8gg7wHWrdmoU8qkk6//kVBj2owf63NdzfbzcT
 fCjd58QGi2ggTjyzBu/gQtTXhxHQcxm3S8EtGcd49a+3Ula+Oy6b/64I1b3zjOqWd1q9
 ip1w==
X-Forwarded-Encrypted: i=1;
 AL+hErE/xx+64OvYevv/NHlO1+FtiEkO5etJqCX+frZGWKTfeZ/fZZov1bA6scAb92VqR+AuthZtVjdp0YY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEJcfxHHxfOsfkuhVsx6XNCmCPjwER3CKEf/7X8gaLfHmbfpazK
 71XsNK20zLNPG3Bhnb4nGE/lOeC9DC8RXjokTuJx+5VWIqXItek+F2UKFWwM1eZDCWp3Hb+bWtM
 mX42FuQlLF/SIhdtXGt/w3pXlcD18f0wz+zhlWfwb3+AZMF+rGsSlbKIe6Ic2Y6GQTXY5Ew==
X-Gm-Gg: AZFdTZenEs55r68jsc8Q0YbOmFIAQtmByHLRW9LY3SCsR8RbcRBS8Fd9RwHin09iRIu
 u7PAVKwGGAmGm7GJgNqnHH8k02vkylbP+E1FR6/JtQmNJvKE0UGOmaysa3uPtaZtgHmYK4v86U7
 PdPrcxZQi5GKwUowbSU2GjgtRDvfDPREqEFmn5QYqBZsuCSSty/raDRmkmUnOcim7fmdju9HP0a
 1s799YuEQ/URqJFcC2rZPAswJarpIzH5PzGcrdi/8U4nojC+7wJw/hmukV/wfUI40QSYOt4Kziv
 thXe7ushjKkTLWKdH2ZK0RUpAmVrMTsecbd8y4K3ev36g8BCN3pXBWeozSuwRaiHPuS49c+XTo+
 tzfBcgBRgfvhGwn3ambp/YEJdPqVimV/Os+a7iUYAWXVw
X-Received: by 2002:a05:6000:2308:b0:4dd:4e9b:95fb with SMTP id
 ffacd0b85a97d-4dd4e9b973dmr4212226f8f.53.1796716192486; 
 Mon, 07 Dec 2026 23:49:52 -0800 (PST)
X-Received: by 2002:a05:6000:2308:b0:4dd:4e9b:95fb with SMTP id
 ffacd0b85a97d-4dd4e9b973dmr4212186f8f.53.1796716192024; 
 Mon, 07 Dec 2026 23:49:52 -0800 (PST)
Received: from [192.168.0.9] ([47.64.115.217])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172f3635csm29374087f8f.26.2026.12.07.23.49.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 23:49:51 -0800 (PST)
Message-ID: <c8e2e8ff-a6dd-4108-a2fd-6385f93bbb9e@redhat.com>
Date: Tue, 8 Dec 2026 08:49:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not
 only hibernation
To: "Kim, Dongwon" <dongwon.kim@intel.com>, David Airlie
 <airlied@redhat.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Simona Vetter <simona@ffwll.ch>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>,
 Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 Jiqian Chen <Jiqian.Chen@amd.com>
References: <20261207111654.524381-1-thuth@redhat.com>
 <SJ0PR11MB671733A05DCF2CF9728FC875FA572@SJ0PR11MB6717.namprd11.prod.outlook.com>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <SJ0PR11MB671733A05DCF2CF9728FC875FA572@SJ0PR11MB6717.namprd11.prod.outlook.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: GotrEEhAfIXlmR6lgTdmrT0hujiqTAb50_cI89ZPSOg_1796716193
X-Mimecast-Originator: redhat.com
Content-Language: en-US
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 07.12.26 um 19:27 schrieb Kim, Dongwon:
> Hi,
> 
>> Subject: [PATCH] drm/virtio: Restore objects after suspend-to-RAM, not only
>> hibernation
>>
>> This patch fixes a problem that occurs when doing a S3 suspend of a VM that
>> has a virtio-gpu device:
>>
>> The virtio-gpu device does not advertise PCI_PM_CTRL_NO_SOFT_RESET,
>> virtio_pci_suspend() handles suspend-to-RAM through the same
>> virtio_pci_freeze()/virtio_pci_restore() path as hibernation. That path calls
>> virtgpu_freeze(), which resets the device, and
>> virtio_device_restore() resets it again on resume. Such a reset destroys all
>> resources on the host side.
>>
>> However, the objects on obj_restore_list are only unreferenced and recreated
>> when vgdev->hibernated is set, and that flag is only set from the
>> PM_HIBERNATION_PREPARE notifier. After an S3 cycle the guest keeps using
>> resource IDs the host no longer knows about, and the first use after resume
>> fails with VIRTIO_GPU_RESP_ERR_INVALID_RESOURCE_ID for SET_SCANOUT,
>> RESOURCE_FLUSH and TRANSFER_TO_HOST_2D:
>>
>>   [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203
>> (command 0x103)  [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]]
>> *ERROR* response 0x1203 (command 0x104)
>> [drm:virtio_gpu_dequeue_ctrl_func [virtio_gpu]] *ERROR* response 0x1203
>> (command 0x105)
>>
>> Whether the objects have to be recreated depends on whether the device is
>> reset, not on the kind of system sleep. virtgpu_freeze() always resets it, so
>> always unreference the objects before the reset and recreate them in
>> virtgpu_restore() and on the freeze error path.
>>
>> This leaves vgdev->hibernated without users, so remove it and reduce the PM
>> notifier to the check that refuses hibernation with virgl 3D.
>>
>> Fixes: 78e434bdc0ab ("drm/virtio: Add PM notifier to restore objects after
>> hibernation")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Thomas Huth <thuth@redhat.com>
>> ---
>>   drivers/gpu/drm/virtio/virtgpu_drv.c | 15 +++------------
>> drivers/gpu/drm/virtio/virtgpu_drv.h |  1 -
>> drivers/gpu/drm/virtio/virtgpu_kms.c | 16 +++-------------
>>   3 files changed, 6 insertions(+), 26 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c
>> b/drivers/gpu/drm/virtio/virtgpu_drv.c
>> index 52c174f9bff7f..32d82da93bc1e 100644
>> --- a/drivers/gpu/drm/virtio/virtgpu_drv.c
>> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
>> @@ -185,14 +185,6 @@ static unsigned int features[] = {  };
>>
>>   #ifdef CONFIG_PM_SLEEP
>> -static void virtgpu_hibernation_restore(struct virtio_gpu_device *vgdev) -{
>> -	if (vgdev->hibernated) {
>> -		vgdev->hibernated = false;
>> -		virtio_gpu_object_restore_all(vgdev);
>> -	}
>> -}
>> -
>>   static int virtgpu_freeze(struct virtio_device *vdev)  {
>>   	struct drm_device *dev = vdev->priv;
>> @@ -205,8 +197,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>>   		return error;
>>   	}
>>
>> -	if (vgdev->hibernated)
>> -		virtio_gpu_object_unref_all(vgdev);
>> +	virtio_gpu_object_unref_all(vgdev);
>>
>>   	flush_work(&vgdev->obj_free_work);
>>   	flush_work(&vgdev->ctrlq.dequeue_work);
>> @@ -231,7 +222,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
>>   	return 0;
>>
>>   err_resume:
>> -	virtgpu_hibernation_restore(vgdev);
>> +	virtio_gpu_object_restore_all(vgdev);
>>
>>   	drm_mode_config_helper_resume(dev);
>>
>> @@ -252,7 +243,7 @@ static int virtgpu_restore(struct virtio_device *vdev)
>>
>>   	virtio_device_ready(vdev);
>>
>> -	virtgpu_hibernation_restore(vgdev);
>> +	virtio_gpu_object_restore_all(vgdev);
>>
>>   	error = drm_mode_config_helper_resume(dev);
>>   	if (error) {
>> diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h
>> b/drivers/gpu/drm/virtio/virtgpu_drv.h
>> index f3bbbe4468bf1..98c05ea49f389 100644
>> --- a/drivers/gpu/drm/virtio/virtgpu_drv.h
>> +++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
>> @@ -289,7 +289,6 @@ struct virtio_gpu_device {
>>   	bool has_host_visible;
>>   	bool has_context_init;
>>   	bool has_blob_alignment;
>> -	bool hibernated;
>>   	struct virtio_shm_region host_visible_region;
>>   	struct drm_mm host_visible_mm;
>>
>> diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c
>> b/drivers/gpu/drm/virtio/virtgpu_kms.c
>> index 1d4d3bf46a202..b113c7a0f524c 100644
>> --- a/drivers/gpu/drm/virtio/virtgpu_kms.c
>> +++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
>> @@ -145,19 +145,9 @@ static int virtio_gpu_pm_notifier(struct
>> notifier_block *nb, unsigned long mode,
>>   						struct virtio_gpu_device,
>>   						pm_nb);
>>
>> -	switch (mode) {
>> -	case PM_HIBERNATION_PREPARE:
>> -		if (vgdev->has_virgl_3d) {
>> -			DRM_ERROR("S4 not allowed when VIRGL is
>> enabled\n");
>> -			return notifier_from_errno(-EPERM);
>> -		}
>> -
>> -		vgdev->hibernated = true;
>> -		break;
>> -
>> -	case PM_POST_HIBERNATION:
>> -		vgdev->hibernated = false;
>> -		break;
>> +	if (mode == PM_HIBERNATION_PREPARE && vgdev->has_virgl_3d) {
>> +		DRM_ERROR("S4 not allowed when VIRGL is enabled\n");
>> +		return notifier_from_errno(-EPERM);
>>   	}
>>
>>   	return NOTIFY_DONE;
>> --
>> 2.56.1
> 
> The reason the restore was gated on hibernation only is that the
> original intent was for S3 not to reset the device at all, since the
> host resources should survive a suspend. Dmitry raised the same point
> when my old patch was posted:
> 
>    https://lists.freedesktop.org/archives/dri-devel/2025-July/514490.html
> 
> QEMU can do this today with "x-pcie-pm-no-soft-reset=true", but only
> when virtio-gpu is on a PCIe port, since QEMU only adds the PM
> capability there; on conventional PCI there is no PM cap, so the kernel
> cannot tell and always resets.

Ah, that's good to know, thanks for the pointer! Unfortunately, the 
capapbility seems to be disabled by default, so I assume that in most cases 
this NO_SOFT_RESET won't be set for VMs.

> I'm not against restoring the objects on S3 as well -- it's clearly
> needed for hosts that don't advertise NO_SOFT_RESET, and on hosts that
> do, this code is never reached. But shouldn't we also look at fixing
> this on the QEMU side, i.e. have QEMU advertise NO_SOFT_RESET for
> virtio-gpu regardless of the bus type, so that S3 doesn't destroy the
> host resources in the first place?
If I got that right, that NO_SOFT_RESET bit is advertised via a capability 
in the extended PCIe config space, isn't it? If so, I'm sorry but then it 
only exists for PCIe devices, but not for normal PCI devices.

So basically: For QEMU's pc-i440fx machine (which does not have PCIe), this 
bit cannot be set. But for the q35 machine, it can be enabled.

So what we likely can do to improve the situation on the QEMU side: Enable 
this bit by default for the q35 machine, since it's still disabled by 
default there and the most users likely are not aware of the switch. WDYT?
(But for the i440fx machine and q35 of older QEMU versions, we still have to 
include my patch here to fix the problem).

  Thomas

