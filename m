Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35AB606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYkcNrB8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 97E5910F8CA;
	Mon, 14 Dec 2026 17:24:58 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5388910E450
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 04:36:59 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-387486ad5abso5378555eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 20:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797223018; x=1797827818; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
 b=OYkcNrB8PDWzps8AMNUjm6SM0gsw6DxD2upAMSmIviDF5pCsV0Qsfouv06KgzKuDia
 JslNFnBXooo4V0m/Ra5Ckg1O5oZlwMZNw3LwZWY0JExYJ5KLyd0BeqlO+cYIXF0I0tRx
 n83Kw8bbc6MNv9346UoN9ooJWtZWuUGoqYwZ+Ay+i5YLthK9dnuR3/lZMV8FT6ZCxfGp
 nMXNqtoae2J9uhcs3XTfMtl/vy4IL152yAHkoEgykj38DOwtOBusL6zFp7BHfjhY1pVu
 Ha3BE17XH6pPiunG0CGn+rjf+dNDe6EpX1s/f7daC0YBCaRPG7zHnL8gXU7wwewalEVt
 dxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797223018; x=1797827818;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zJlal0vyDP7D1FRjhOGj+3A8N9zZkjtkylirFbmoWqI=;
 b=BiSVQFWCVRciG8FLDiBftualHXoYvkrcAMLayxbrVZfWM0l6uoM39nLZWgltacMir6
 59Xn2JSzw8Aj5UQOmNZMo+3OIMR9gKUsJuTYkilDohEhnoBeM0KMN+iSWmzWd0EeEc1y
 F0GiQKFB+JUgE085fy0/1yTMiW6K38RQCOujXTupppvyXv2YEAm3+iYk7KSKfXJL1nRd
 4hLj1jXIppkLXc8ZKiotmdu5wRsMhgH8luxwh3iQq4BuuWaXTs0Wl4CohctN3woOvFOB
 Jki8xqkPxaN94SteNSNwYjXJOIWv6HwPkOPdaDlTd855AT7mPyJMHvODoFWodoq04ldc
 hWfA==
X-Forwarded-Encrypted: i=1;
 AL+hErHDfvH2qcwi2+PLLdSwiPQI5lJtMpOwStcq/I1oDMWFAMCz9dO8beYdU63I998qLu0k4/ALkFYLCe8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uERnHghOrZC4cFErzTRpmJBL089Wx10RjVRzlnFM0Frj54aikW1
 6teIIwfWSKloSchNGJ676BBvbYLRSZhL/wyH0u1aiXX3iwtsLyCfdkXy
X-Gm-Gg: AZFdTZc33BP2jq99Z+03aRMa3jvjc3qQ9rFK+advznNLia3BzjeJ27txJWKycrezmrp
 W29U8Gkhuz02+p05+HhHfZV4D035EuAkQbld/HxNc29+KHXj/MCCbVfoZBOovOI0SSkDj3e5FRm
 HeoTtkSkzbAyknLYBINneTZbByzBY8FdIQhtLjp+KTjA2jzKqK2SmIPvGx/6jN3POJC9UWAPIj7
 voE4OU0Bfr4/r000hOCVQlnbpJTe6DA+oBKsL7HfORxYB7rSdgvDkuZiKBbyfcqBEHdKLHXZ88/
 oHij2uZ0i48/cSeK5PZywwCvPvjSY/LMy5XZCVhOa4SgCNqSAbMszxqNwDU5Pg6+DrIxBUVbLyI
 TnapXVcPGHvPu9TGO54HOq4Ib9F0mCGwNUqDc81XWhBKlaEvsndpJ/kd/VTZlT2vEiJ2vATQXfJ
 5rf3RLpl6TTXjwukVOi0qvo/hP56ORwhtxDEkt2EU5umZeFpn7IvTv2s+Bn1ifJ5xPdh9tBbJpy
 6tCasHmlIzdK4jHd25K60hfrCnfYUjLfzP4Ch/K239T/NCryxevgdWY1IuiDqLH8B4Ei3ZxBJ+x
 /9I+7LzS2np1aALCBuxHRV02u4cIwIb2mMpUlmpMJcqh+hrGMPn6ewKRJwk=
X-Received: by 2002:a05:7301:3808:b0:36f:551:2bd5 with SMTP id
 5a478bee46e88-389f6455f8emr6639132eec.32.1797223018321; 
 Sun, 13 Dec 2026 20:36:58 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com
 ([2400:4053:d960:1a00:95c:2128:a1b3:c700])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76abdf4sm39438817eec.14.2026.12.13.20.36.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 20:36:57 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, yongxing.mou@oss.qualcomm.com,
 kumar.singh@oss.qualcomm.com, srini@kernel.org,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-sound@vger.kernel.org
Subject: drm/msm/dp: audio playback fails with -EIO on modeset while DP audio
 is active
Date: Mon, 14 Dec 2026 13:36:42 +0900
Message-ID: <20261214043642.2558980-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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

I am encountering the following issue and would like to ask a question.

Issue:
When switching display modes while audio is playing via DisplayPort (DP),
the application currently playing audio receives an -EIO error and stops.
Furthermore, the mode-switching process itself is delayed, as it waits
for the application to close the device (up to a maximum of 5 seconds).

Environment:
Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon Q6A DTS
series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version firmware.
I have confirmed that the relevant code is identical in linux-next
(as of 20261211).

Reproduction Steps:
While playing audio over HDMI using speaker-test, switch the refresh rate
from 74.97 Hz to 60 Hz using modetest.
Commands (hdmi_dp is card 0, device 0, the HDMI output):
  speaker-test -D hdmi_dp -c 2 -t sine -f 440 &
  modetest -M msm -s 36:1920x1080-60

Log (with drm.debug=0x100): Mainlink turns off -> speaker-test terminates
with error -5 -> Audio disabled (0xc0) -> Mainlink becomes READY (total
duration: approx. 1.05 seconds). When no audio is playing, the switch
takes approximately 0.11 seconds.
dmesg (drm.debug=0x100):
[  374.523768] DPTEST: modeset to 60 Hz start
[  374.654478] [drm:msm_dp_ctrl_push_idle] mainlink off
[  375.656487] [drm:msm_dp_audio_enable] dp_audio_cfg = 0xc0
[  375.664774] [drm:msm_dp_ctrl_enable_mainlink_clocks] enable link clocks
[  375.701005] [drm:msm_dp_ctrl_on_stream] mainlink READY

speaker-test:
Write error: -5,Input/output error
xrun_recovery failed: -5,Input/output error
Transfer failed: Input/output error

Switching back to 74.97 Hz after speaker-test had exited (no audio):
[  384.569174] [drm:msm_dp_ctrl_push_idle] mainlink off
[  384.680340] [drm:msm_dp_ctrl_on_stream] mainlink READY

Relevant Code Analysis:
From reading the code, msm_dp_display_audio_notify_disable waits for
audio_comp for up to 5 seconds before stopping the display.

Note:
This thread might be related to this.
https://lore.kernel.org/all/20260616151252.3599089-2-kumar.singh@oss.qualcomm.com/

Question:
What is the expected behavior for handling DP audio during a display mode
switch?

This inquiry includes information researched with the assistance of Claude.

Thanks,
Shigeaki
